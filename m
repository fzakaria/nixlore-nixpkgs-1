From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Wed, 18 Jun 2025 04:00:43 +0000
Message-ID: <417684.c2982592980@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982592980
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs commit c1d715fce65a032123e885024516498277aab2ca does have the error.

The very next commit cb3f7bdbf8c0d9ed3a79bb2cbbab2b6553be534b does not have the error.

This is 100% reproducible.

This would seem to say that cb3f7bdbf8c0d9ed3a79bb2cbbab2b6553be534b did something to fix the error. 

But that commit does nothing but change the django-stubs-ext version. And I can't see how this could possibly be connected.


```
[robotica@brian:~]$ try() { nix shell 'github:NixOS/nixpkgs/'$1'#piper-tts' --command ./dotest; }

[robotica@brian:~]$ cat dotest
#!/bin/sh
set -ex
ls -l $(which piper)
echo "I am robotica" | piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
[robotica@brian:~]$ try c1d715fce65a032123e885024516498277aab2ca
++ which piper
+ ls -l /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper
-r-xr-xr-x 1 root root 2937320 Jan  1  1970 /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper
+ echo 'I am robotica'
+ piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
./dotest: line 4:  4160 Done                    echo "I am robotica"
      4161 Illegal instruction     (core dumped) | piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa

[robotica@brian:~]$ try cb3f7bdbf8c0d9ed3a79bb2cbbab2b6553be534b
++ which piper
+ ls -l /nix/store/sf7p2fjpy6a7wfhrj42qf7k4gxxlij50-piper-2023.11.14-2/bin/piper
-r-xr-xr-x 1 root root 2937320 Jan  1  1970 /nix/store/sf7p2fjpy6a7wfhrj42qf7k4gxxlij50-piper-2023.11.14-2/bin/piper
+ echo 'I am robotica'
+ piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
[2025-06-18 13:52:44.829] [piper] [info] Loaded voice in 3.77225719 second(s)
[2025-06-18 13:52:44.830] [piper] [info] Initialized piper
/tmp/aaa
[2025-06-18 13:52:45.316] [piper] [info] Real-time factor: 0.3490018823467548 (infer=0.474072761 sec, audio=1.3583673469387756 sec)
[2025-06-18 13:52:45.316] [piper] [info] Terminated piper

```
