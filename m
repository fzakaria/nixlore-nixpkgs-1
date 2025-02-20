From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Thu, 20 Feb 2025 23:30:30 +0000
Message-ID: <370444.rc1964497529@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1929714155@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1929714155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1964497529
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +                      default = generator.config.name;
> +                      defaultText = "Name of the generator";
> +                    };
> +                    deploy = lib.mkOption {
> +                      description = ''
> +                        Whether the file should be deployed to the target machine.
> +
> +                        Enable this if the generated file is only used as an input to other generators.

Ah, that makes sense, thanks! For the record, the reason I was asking this question was because I was trying to understand what mechanism would ensure that services would get restarted when secrets change. In other words, is the vars interface missing something like [sops-nix's `restartUnits` functionality](https://github.com/Mic92/sops-nix?tab=readme-ov-file#restartingreloading-systemd-units-on-secret-change) to annotate this relationship, or perhaps some other mechanism to ensure restarts (such as requiring that vars backends always generate ["input addressed secret paths"](https://github.com/Mic92/sops-nix/issues/648)).

You, me, @a-kenji, @Kranzes (and others) spent some time discussing this last week. My summary of the conversation:

1. Generators that store secrets completely "out of band" (such as the on machine backend in this PR) cannot possibly implement something like "input addressed secret paths".
2. We don't need to expose an additional api similar to sops-nix's `restartUnits` functionality, because we can already achieve this with systemd functionality.
 (set up a unit to watch the file, trigger a restart of our service based on that)
   - We could propose a patch to systemd to have it automatically watch the files that that `LoadCredential` points at and restart them.
     - @Kranzes pointed out that this wouldn't be possible for systemd to do if `LoadCredential` points at a socket. Still, this does feel like something that should be supported in systemd... somehow.
