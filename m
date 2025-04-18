From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: add htpasswd-file setting
Date: Fri, 18 Apr 2025 09:40:29 +0000
Message-ID: <398536.c2815088858@nixpkgs.nixlore.dev>
In-Reply-To: <398536@nixpkgs.nixlore.dev>
References: <398536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398536#issuecomment-2815088858
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails by default because null can't be a string:
> 
> ```
>        … while evaluating a path segment
>          at /nix/store/kps87y43klgpw96y33i05aacmg7pqyj0-source/nixos/modules/services/backup/restic-rest-server.nix:93:27:
>            92|           --path ${cfg.dataDir} \
>            93|           --htpasswd-file ${cfg.htpasswd-file} \
>              |                           ^
>            94|           ${lib.optionalString cfg.appendOnly "--append-only"} \
> 
>        error: cannot coerce null to a string: null
> ```

I am so, so sorry. Made Pr to fix: https://github.com/NixOS/nixpkgs/pull/399692 . Review would be appreciated.
