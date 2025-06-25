From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlabels: init at 1.0.0
Date: Wed, 25 Jun 2025 12:35:19 +0000
Message-ID: <419840.rc2166610210@nixpkgs.nixlore.dev>
In-Reply-To: <419840.r2957902957@nixpkgs.nixlore.dev>
References: <419840@nixpkgs.nixlore.dev> <419840.r2957902957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419840#discussion_r2166610210
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tekens-streamlabels/package.nix b/pkgs/by-name/te/tekens-streamlabels/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    longDescription = ''
> +      A simple Go program to generate text files containing Twitch stream information like newest followers, subscribers, and bits leaderboard. 
> +      These files can then be used as sources in OBS Studio or other streaming software.
> +    '';
> +    homepage = "https://github.com/teken/streamlabels";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ "teken" ];
> +  };

```suggestion
  meta = {
    description = "A small go app to get basic stream labels for twitch";
    longDescription = ''
      A simple Go program to generate text files containing Twitch stream information like newest followers, subscribers, and bits leaderboard. 
      These files can then be used as sources in OBS Studio or other streaming software.
    '';
    homepage = "https://github.com/teken/streamlabels";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [
      teken
    ];
  };
```
1. `lib` is a large scope, and `with`-ing it in large quantities slows down eval.
2. Maintainers are variables in `/maintainers/maintainer-list.nix`, add yourself there.
