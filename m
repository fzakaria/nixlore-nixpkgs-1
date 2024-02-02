From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 02 Feb 2024 01:30:47 +0000
Message-ID: <282022.c1922624037@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#issuecomment-1922624037
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that gives me pause is the handling of `root=`, and how it relates to https://github.com/NixOS/nixpkgs/issues/285254. I think we might instead want something like

```
options.boot.initrd.rootFS = mkOption {
  type = types.enum [ "fstab" "gpt-auto" ];
};
```

so that it can be extended with the other options that systemd supports in the future, rather than having this `boot.initrd.gptAutoRoot.enable` option.
