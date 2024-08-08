From: "stuzenz" <stuzenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama 0.3.1 option for cuda no longer seems to be invoking the GPU
Date: Thu, 08 Aug 2024 07:04:47 +0000
Message-ID: <333123.c2275098468@nixpkgs.nixlore.dev>
In-Reply-To: <333123@nixpkgs.nixlore.dev>
References: <333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333123#issuecomment-2275098468
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have found something. I went to the ollama project and looked at their issues. I found this on error 999 (which was showing in my logs.

https://github.com/ollama/ollama/issues/5464

along with this one

https://github.com/ollama/ollama/issues/1895

Which also leads to

https://stackoverflow.com/questions/58595291/runtime-error-999-when-trying-to-use-cuda-with-pytorch

I tried some of the modprobe suggestions - but I think what got it working this time was these two commands

```
 sudo modprobe nvidia_uvm
# rebooted and tried again - but the GPU was only utilised after doing the following
 systemctl daemon-reload
 systemctl restart ollama

```

My current thinking is the nix derivation might be fine - but the upstream ollama might have some issues with how it is working with cuda.


![Screenshot from 2024-08-08 18-54-36](https://github.com/user-attachments/assets/7f0f3967-2449-4b07-88b4-974a9bbf9f1e)

It seems there could be some continual instability with the service due to this - but at least I have a better idea of work arounds for it. I am hoping this is helpful for others who may have the same problem.
