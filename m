From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: frigate: How to download openvino model?
Date: Mon, 08 Sep 2025 07:19:31 +0000
Message-ID: <401399.c3264939346@nixpkgs.nixlore.dev>
In-Reply-To: <401399@nixpkgs.nixlore.dev>
References: <401399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401399#issuecomment-3264939346
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @luochen1990

I guess it's a little late, but I just stumbled over this issue yesterday.

> This [frigate document](https://docs.frigate.video/configuration/object_detectors#ssdlite-mobilenet-v2) says: "An OpenVINO model is provided in the container at ...", but when using NixOS, there is no such file.

The documentation is referring to the Frigate Docker image, so of course NixOS does not have this file.

Also, `openvino-dev` and included tools such as `omz_downloader` are [deprecated](https://pypi.org/project/openvino-dev/), so there is no reason for NixOS to include this package (anymore).

The recommended alternative for `omz_downloader` is Hugging Face (respectively the Hugging Face CLI). But actually you don't necessarily need the Hugging Face CLI to download the required files.

I've let Claude AI create a derivation that downloads models from Hugging Face. Chances are that not everything actually makes sense, but it works for me:
```
{
  lib,
  stdenv,
  python3,
  cacert,
  curl,
}: {
  repo,
  sha256,
  description ? "HuggingFace model ${repo}",
  cocoLabelmap ? "coco_91cl_bkgr.txt", # Default to 91 classes with background
}:
stdenv.mkDerivation {
  pname = "huggingface-model-${lib.replaceStrings ["/"] ["-"] repo}";
  version = "1.0";

  outputHashMode = "recursive";
  outputHashAlgo = "sha256";
  outputHash = sha256;

  nativeBuildInputs = [
    python3.pkgs.huggingface-hub
    python3
    cacert
    curl
  ];

  src = null;
  dontUnpack = true;

  buildPhase = ''
    export HOME=$TMPDIR
    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
    export HF_HUB_CACHE=$TMPDIR/huggingface

    mkdir -p $HF_HUB_CACHE

    # Download the model using huggingface-cli
    huggingface-cli download ${repo} --local-dir ./model --local-dir-use-symlinks False

    # Download COCO labelmap for object detection models
    curl -L https://raw.githubusercontent.com/openvinotoolkit/open_model_zoo/master/data/dataset_classes/${cocoLabelmap} -o ./model/${cocoLabelmap}
  '';

  installPhase = ''
    mkdir -p $out
    cp -r model/* $out/

    # Create a metadata file for easy reference
    cat > $out/model-info.json << EOF
    {
      "repo": "${repo}",
      "description": "${description}"
    }
    EOF
  '';

  meta = with lib; {
    inherit description;
    homepage = "https://huggingface.co/${repo}";
    license = licenses.unfree; # Most HF models have various licenses
    platforms = platforms.all;
  };
}
```
In my overlays, I can then create a package like this:
```
huggingface-model-ssdlite-mobilenet-v2-fp16 = final.fetchHuggingFaceModel {
  repo = "katuni4ka/ssdlite_mobilenet_v2_fp16";
  description = "SSDLite MobileNet v2 FP16 model for object detection";
  cocoLabelmap = "coco_91cl_bkgr.txt"; # 91 classes with background (recommended for SSD models)
  sha256 = "sha256-fKmjT+CIgUztcQmAiNdzL/QCZRlh2jF/N7LPdZDTXr4=";
};
```
And then in Frigate, I can reference these files like this:
```
model = {
  width = 300;
  height = 300;
  input_tensor = "nhwc";
  input_pixel_format = "bgr";
  path = "${pkgs.huggingface-model-ssdlite-mobilenet-v2-fp16}/ssdlite_mobilenet_v2_fp16.xml";
  labelmap_path = "${pkgs.huggingface-model-ssdlite-mobilenet-v2-fp16}/coco_91cl_bkgr.txt";
};
```
If anyone has recommendations for improvements, they are very welcome. But it works for me like this. Hope this helps.
