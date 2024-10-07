From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92
Date: Mon, 07 Oct 2024 11:09:21 +0000
Message-ID: <347052.rc1790011160@nixpkgs.nixlore.dev>
In-Reply-To: <347052.patch.a09e225c2d0a@nixpkgs.nixlore.dev>
References: <347052@nixpkgs.nixlore.dev> <347052.patch.a09e225c2d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347052#discussion_r1790011160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    substituteInPlace deepface/detectors/OpenCv.py \
> +      --replace-fail "opencv_home = cv2.__file__" "opencv_home = os.readlink(cv2.__file__)" \
> +      --replace-fail "folders = opencv_home.split(os.path.sep)[0:-1]" "folders = opencv_home.split(os.path.sep)[0:-4]" \
> +      --replace-fail "return path + \"/data/\"" "return path + \"/share/opencv4/haarcascades/\""
> +  '';
> +
> +  propagatedBuildInputs = [

```suggestion
  build-system = [ setuptools ];

  dependencies = [
```
