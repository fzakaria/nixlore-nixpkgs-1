From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Fri, 19 Apr 2024 16:53:10 +0000
Message-ID: <305348.c2066942392@nixpkgs.nixlore.dev>
In-Reply-To: <305348@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#issuecomment-2066942392
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to design an initial update script but having trouble to update the model version.
```nix
  passthru = {
    updateScript = writeScript "update-rnnoise.sh" ''
      #!/usr/bin/env nix-shell
      #!nix-shell -i bash -p curl jq common-updater-scripts
      res="$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
        -sL "https://api.github.com/repos/${src.owner}/${src.repo}/tags?per_page=1")"

      version="$(echo $res | jq '.[0].name | split("v") | .[1]' --raw-output)"
      update-source-version ${pname} "$version" --ignore-same-hash
    '';
  };
```

Anyone has an idea?
