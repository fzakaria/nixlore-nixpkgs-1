From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Mon, 19 Aug 2024 10:17:35 +0000
Message-ID: <325391.c2296216753@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2296216753
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I got something.

On the NixOS package, we configure the `alembic.ini` configuration to the folder where the scripts are located
This config is ignored in the `backup_v2/alchemy_exporter.py` script, as it uses a blank config to setup the restoration.
Substituting to the good path should fix the alchemy scripts path error

Try with:
```
package = pkgs.mealie.overrideAttrs (o: {
    postPatch = o.postPatch + ''
        substituteInPlace mealie/services/backups_v2/alchemy_exporter.py \
            --replace-fail '"script_location", path.join(PROJECT_DIR, "alembic")' '"script_location", "${o.src}/alembic"'
    '';
});
```

Let me know if that fixes the issue, I may open a PR in upstream for this if that resolves the issue
