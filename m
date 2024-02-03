From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: only override pkg if it has a `nodeRuntimes` arg
Date: Sat, 03 Feb 2024 21:16:46 +0000
Message-ID: <286063.c1925457373@nixpkgs.nixlore.dev>
In-Reply-To: <286063@nixpkgs.nixlore.dev>
References: <286063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286063#issuecomment-1925457373
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot!

I can confirm it resolves the issue. I tested it by updating my example flake input to use your fork with the change in it, and was able to build (and run) the virtual machine.

After logging into the VM I created, I reviewed the systemd unit, and validated that the version I need was configured instead of the latest version in nixpkgs, which is far greater than v.2.299.1.

```
[adrian@runner-1:~]$ cat /etc/systemd/system/github-runner-runner-1.service 
   ... Lots of output
ExecStart=/nix/store/h8izw1nvvalzs0yk1g2hcahzvbmf0345-github-runner-2.299.1/bin/Runner.Listener run --startuptype service
   ... Lots more output
```
