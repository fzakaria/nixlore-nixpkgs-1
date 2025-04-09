From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Wed, 09 Apr 2025 12:06:20 +0000
Message-ID: <396196.c2789478404@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2789478404
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did start writing a bash script, which updates plugins, depending on the `@source` attribute.

I am however stuck on update-source-version throwing an error
```bash
  #!/usr/bin/env nix-shell
  #!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts gawk
  
  set -eux
  
  NIXPKGS_DIR="$PWD"
  
  # TODO: This has to be made available to the script and not hardcoded
  NAME="mount"
  PNAME="mount.yazi"
  
  OWNER=$(nix eval --raw -f "$NIXPKGS_DIR" yaziPlugins."$NAME".src.owner)
  REPO=$(nix eval --raw -f "$NIXPKGS_DIR" yaziPlugins."$NAME".src.repo)
  YAZI_VERSION=$(nix eval --raw -f "$NIXPKGS_DIR" yazi-unwrapped.version)
  
  # Get the updated plugin
  URL=https://raw.githubusercontent.com/"$OWNER"/"$REPO"/refs/heads/main
  [[ $OWNER == "yazi-rs" ]] &&  URL="$URL/$PNAME/main.lua" || URL="$URL/main.lua"
  UPDATED_PLUGIN=$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$URL")
  
  # Query for the version
  RAW_REQUIRED_VERSION=$(printf "%s" "$UPDATED_PLUGIN" |head -n 1 )
  REQUIRED_VERSION=${RAW_REQUIRED_VERSION#*since\ }
  
  printf "%s\n" "$REQUIRED_VERSION" "$YAZI_VERSION"
  if  ! printf "%s\n" "$REQUIRED_VERSION" "$YAZI_VERSION" | sort -C -V; then
     echo "$NAME-plugin is unable to update"
     exit 0
  fi
  
  echo "Upating code source"
  # FIX: update-source-version: error: Couldn't locate old source hash 'sha256-nZ8yfnKvNLM5aA+mmQ3PkfM5lwSKwWnkQewcg9GwseI=' (or it appeared more than once) in '/data/Software/nixpkgs/pkgs/by-name/ya/yazi/plugins/default.nix'!
  update-source-version yaziPlugins.$NAME HEAD --source-key=src
```
update-script.sh
