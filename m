From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker swarm stacks sometimes stuck on boot, docker may start too early (suspecting systemd service's after property)
Date: Tue, 15 Oct 2024 11:22:09 +0000
Message-ID: <323841.c2413616877@nixpkgs.nixlore.dev>
In-Reply-To: <323841@nixpkgs.nixlore.dev>
References: <323841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323841#issuecomment-2413616877
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took some time to test various configurations, I could not replicate the issue so I had to wait between each tweak.

I finally have a working configuration and the issue seems definitively fixed. Thanks to exoscale.com, a IaaS provider who helped me. Here is the patch I applied:

```nix
mkIf (cfg.virtualisation.docker.enable && config.services.cloud-init.enable) {
  systemd.services.docker.after = [ "cloud-config.target" ];
}
```

I believe this fix could be applied in the nixpkgs module, but I don't know very well cloudinit and don't feel comfortable to submit a PR without feedback from others. Any opinion about it?
