From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: move storage.settings default into config
Date: Mon, 06 May 2024 13:06:16 +0000
Message-ID: <307498.c2095976935@nixpkgs.nixlore.dev>
In-Reply-To: <307498@nixpkgs.nixlore.dev>
References: <307498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307498#issuecomment-2095976935
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this change breaks previously valid config for me without an very good error-message/hint in the option-description should this be added or a workaround?

```
       error: The option `virtualisation.containers.storage.settings.storage.driver' has conflicting definition values:
       - In `/nix/store/w4nyjf2jypal7d9ya3lss269y2q3mkm8-source/nodes/bsPF1201.nix': "btrfs"
       - In `/nix/store/3pif36ks3f56py4wb1dkq6sh0nkf3ygj-source/nixos/modules/virtualisation/containers.nix': "overlay"
```

Before just setting btrfs was fine now you have to use lib.mkForce to use this option at all?
