From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Sat, 18 Oct 2025 08:06:57 +0000
Message-ID: <334180.c3417970182@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-3417970182
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ended up writing a hacky oneshot systemd unit to modprobe it 😕

yup, me too, also after suspend

```nix
systemd.services.fixnvidia = {
  description = "fix nvidia cuda";
  wantedBy = ["post-resume.target"];
  after = ["post-resume.target"];
  script = ''
    export PATH=/run/current-system/sw/bin
    modprobe -r nvidia_uvm
    modprobe nvidia_uvm
  '';
  serviceConfig.Type = "oneshot";
};
```
