From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: add htpasswd-file setting
Date: Fri, 18 Apr 2025 01:03:35 +0000
Message-ID: <398536.c2814280819@nixpkgs.nixlore.dev>
In-Reply-To: <398536@nixpkgs.nixlore.dev>
References: <398536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398536#issuecomment-2814280819
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails by default because null can't be a string:

```
       … while evaluating a path segment
         at /nix/store/kps87y43klgpw96y33i05aacmg7pqyj0-source/nixos/modules/services/backup/restic-rest-server.nix:93:27:
           92|           --path ${cfg.dataDir} \
           93|           --htpasswd-file ${cfg.htpasswd-file} \
             |                           ^
           94|           ${lib.optionalString cfg.appendOnly "--append-only"} \

       error: cannot coerce null to a string: null
```
