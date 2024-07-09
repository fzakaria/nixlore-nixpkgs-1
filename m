From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: wrap python CLIs
Date: Tue, 09 Jul 2024 14:44:42 +0000
Message-ID: <325559.rc1670658023@nixpkgs.nixlore.dev>
In-Reply-To: <325559.patch.39d3e7396c53@nixpkgs.nixlore.dev>
References: <325559@nixpkgs.nixlore.dev> <325559.patch.39d3e7396c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325559#discussion_r1670658023
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvswitch/generic.nix b/pkgs/by-name/op/openvswitch/generic.nix
> @@ -96,6 +99,14 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    wrapProgram $out/bin/ovs-l3ping \
> +      --prefix PYTHONPATH : $out/share/openvswitch/python
> +
> +    wrapProgram $out/bin/ovs-tcpdump \
> +      --prefix PATH : ${tcpdump}/bin \
> +      --prefix PYTHONPATH : $out/share/openvswitch/python
> +    done

```suggestion
```
Stray `done` is a syntax error.
