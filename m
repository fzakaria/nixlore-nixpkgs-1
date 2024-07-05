From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Fri, 05 Jul 2024 13:37:28 +0000
Message-ID: <306516.rc1666820695@nixpkgs.nixlore.dev>
In-Reply-To: <306516.patch.fe27814e3962@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.patch.fe27814e3962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1666820695
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blendfarm/package.nix b/pkgs/by-name/bl/blendfarm/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +      echo "Creating home for blendfarm at ${USERHOMEDIR}"
> +      echo "You can change that by setting BLENDFARM_HOME to another directory"
> +    fi
> +    if [[ -z $BLENDFARM_HOME ]]; then
> +      BLENDFARM_HOME=${USERHOMEDIR}
> +    fi
> +    mkdir -p $BLENDFARM_HOME/BlenderData/nix-blender-linux64 > /dev/null 2>&1
> +    ln -s ${blender}/bin/blender $BLENDFARM_HOME/BlenderData/nix-blender-linux64/blender > /dev/null 2>&1

```suggestion
    ln -s ${lib.getExe blender} $BLENDFARM_HOME/BlenderData/nix-blender-linux64/blender > /dev/null 2>&1
```
