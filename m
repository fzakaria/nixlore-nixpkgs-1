From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Wed, 18 Jun 2025 04:50:26 +0000
Message-ID: <417684.c2982675703@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982675703
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



That does seem very likely.

```
[robotica@brian:~]$ try 95e1bc4b4d9848b8a862a847c80aa25f1134697d
++ which piper
+ ls -l /nix/store/sf7p2fjpy6a7wfhrj42qf7k4gxxlij50-piper-2023.11.14-2/bin/piper
-r-xr-xr-x 1 root root 2937320 Jan  1  1970 /nix/store/sf7p2fjpy6a7wfhrj42qf7k4gxxlij50-piper-2023.11.14-2/bin/piper
+ echo 'I am robotica'
+ piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
[2025-06-18 14:48:34.320] [piper] [info] Loaded voice in 3.791477324 second(s)
[2025-06-18 14:48:34.376] [piper] [info] Initialized piper
/tmp/aaa
[2025-06-18 14:48:34.987] [piper] [info] Real-time factor: 0.4337422412584459 (infer=0.558966872 sec, audio=1.2887074829931973 sec)
[2025-06-18 14:48:34.988] [piper] [info] Terminated piper

[robotica@brian:~]$ try 89d5efb5896215846ad3edabdf1303a1b7f58a84
++ which piper
+ ls -l /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper
-r-xr-xr-x 1 root root 2937320 Jan  1  1970 /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper
+ echo 'I am robotica'
+ piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
./dotest: line 4:  4755 Done                    echo "I am robotica"
      4756 Illegal instruction     (core dumped) | piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /tmp/aaa
```

where 95e1bc4b4d9848b8a862a847c80aa25f1134697d is the commit that updates onnxruntime, and the other commit is the parent
