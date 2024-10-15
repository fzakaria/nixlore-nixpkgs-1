From: "Raikiri" <Raikiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasionally cuda stops working
Date: Tue, 15 Oct 2024 11:49:55 +0000
Message-ID: <348769.c2413696848@nixpkgs.nixlore.dev>
In-Reply-To: <348769@nixpkgs.nixlore.dev>
References: <348769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348769#issuecomment-2413696848
X-GitHub-Login: Raikiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, huge progress. Found this thread: 
https://discuss.pytorch.org/t/userwarning-cuda-initialization-cuda-unknown-error-this-may-be-due-to-an-incorrectly-set-up-environment-e-g-changing-env-variable-cuda-visible-devices-after-program-start-setting-the-available-devices-to-be-zero/129335/2
They recommend this:
```
sudo rmmod nvidia_uvm
sudo modprobe nvidia_uvm
```
This did work for me!
```cpp
[nix-shell:/run/opengl-driver/bin]$ python
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch; torch.cuda.is_available()
True
>>> 
```
