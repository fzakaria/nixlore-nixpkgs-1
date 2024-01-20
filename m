From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 20 Jan 2024 09:16:33 +0000
Message-ID: <270727.rc1460317880@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1460317880
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,207 @@
> [...]
> +    """Return the leading directories of path
> +
> +    Given the path "alsa/conf.d/50-pipewire.conf", for example, this function
> +    returns `[ "alsa", "alsa/conf.d" ]`.
> +    """
> +    parents = list(Path(path).parents)
> +    parents.reverse()
> +    del parents[0]

Could do with a comment to explain that it removes the implicit `.` on relative paths or `/` on absolute ones.
