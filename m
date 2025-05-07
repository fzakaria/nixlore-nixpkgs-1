From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.139.0
Date: Wed, 07 May 2025 20:12:34 +0000
Message-ID: <404971.c2860215754@nixpkgs.nixlore.dev>
In-Reply-To: <404971@nixpkgs.nixlore.dev>
References: <404971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404971#issuecomment-2860215754
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I dug into the server code and it seems like there is no way to preinstall any plugins. So nix cannot do that. The only way seems to be to "deploy" a zipball over HTTP (we could write tests around this).

But a quick POC: I just split the package into an unwrapped variant and a wrapper. I have imperatively installed the [my fork](https://github.com/koush/scrypted/pull/1802) of the `tensorflow-lite` package, which works with python311.

```bash
# Without any special wrapper arguments
$ nix-build -A scrypted
[...]
/nix/store/yps3ac0cfy39l5znlr7c9fzpi6yq5w7c-scrypted
$ ./result/bin/scrypted-serve
Scrypted server starting.
[...]
e Tensorflow Lite Object Detection @scrypted/tensorflow-lite error Error: Failed to install portable python.

# With the correct python version and with needed dlls
$ nix-build -E 'with import ./. {}; scrypted.override { extraPythons = [python311]; extraDependencies = [libusb1]; }'
[...]
/nix/store/6vpxk5fpj5wql27hqsriv5cki41hv3vq-scrypted
$ ./result/bin/scypted-serve
Scrypted server starting.
[...]
model: scrypted_yolov8n_320
File already exists /home/tomvd/.scrypted/volume/plugins/@scrypted/tensorflow-lite/files/v14/scrypted_labels.txt

File already exists /home/tomvd/.scrypted/volume/plugins/@scrypted/tensorflow-lite/files/v14/scrypted_yolov8n_320/best_full_integer_quant.tflite

INFO: Created TensorFlow Lite XNNPACK delegate for CPU.

/home/tomvd/.scrypted/volume/plugins/@scrypted/tensorflow-lite/files/v14/scrypted_yolov8n_320/best_full_integer_quant.tflite /home/tomvd/.scrypted/volume/plugins/@scrypted/tensorflow-lite/files/v14/scrypted_labels.txt

i Tensorflow Lite Object Detection loaded @scrypted/tensorflow-lite
```
