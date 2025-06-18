From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Wed, 18 Jun 2025 00:10:44 +0000
Message-ID: <417684.c2982178144@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982178144
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my bad. Nothing appears in dmesg, no audit, nothing.

This is the command that works under 24.11 (and it also works under 25.05 too):

```
[robotica@brian:/root]$ echo "I am robotica"  | /nix/store/00k2csxxf49fmgc7m4irj9rxmfxydn9z-piper-2023.11.14-2/bin/piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
```

This is the failing command:

```
[robotica@brian:/root]$ echo "I am robotica" | /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
Illegal instruction (core dumped)
```
