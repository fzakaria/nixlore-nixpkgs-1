From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Mon, 11 Mar 2024 22:55:23 +0000
Message-ID: <294532.c1989601329@nixpkgs.nixlore.dev>
In-Reply-To: <294532@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1989601329
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Looks good but maybe an update script would be nice.
> 
> Having some experience with running the nix-update logic, i highly recommend to use the created releases for a update script but not the tags (sadly nix-update loads the releases.atom, which contains both), it sometimes happens that GloriousEggroll pushes the tags but the github releases dont get created due to some ci stuff, last when that happened was 8-32 where a tag was created but no releases exists (and as i read no announcement on the discord that it has been removed i just assume that there had been troubles with ci).

```nix
  passthru.updateScript = writeScript "update-proton-ge" ''
    #!/usr/bin/env nix-shell
    #!nix-shell -i bash -p curl jq common-updater-scripts

    version="$(curl -sL "https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output)"
    update-source-version proton-ge-custom "$version"
  '';
```

or similar should do the job i talked about.
