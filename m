From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Mon, 27 May 2024 02:51:05 +0000
Message-ID: <272954.c2132550681@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#issuecomment-2132550681
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I don't want to bring too much noise to the PR. But I just tried to update tmux-fingers based on the code found here and it didn't work, basically this:

```nix
mkTmuxPlugin rec {
    pluginName = "fingers";
    rtpFilePath = "tmux-fingers.tmux";
    version = "2.1.5";
    src = fetchFromGitHub {
      owner = "Morantron";
      repo = "tmux-fingers";
      rev = version;
      hash = "sha256-gR3u5IVgFxd6uj7l8Ou8GnEvh8AkjRFgIWKCviISweQ=";
      fetchSubmodules = true;
    };
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postInstall = ''
      chmod +x $target/tmux-fingers.tmux
      wrapProgram $target/tmux-fingers.tmux \
        --prefix PATH : ${with pkgs; lib.makeBinPath (
          [ gawk ] ++ lib.optionals stdenv.isDarwin [ reattach-to-user-namespace ]
        )}
    '';
};
```

I had to use the old code and only change the version string and it worked properly:

```nix
pkgs.tmuxPlugins.mkTmuxPlugin rec {
  pluginName = "tmux-fingers";
  rtpFilePath = "load-config.tmux";
  version = "2.1.5";
  src = pkgs.fetchFromGitHub {
    owner = "Morantron";
    repo = "tmux-fingers";
    rev = "${version}";
    sha256 = "sha256-1YMh6m8M6FKf8RPXsOfWCVC5CXSr/MynguwkG7O+oEY=";
  };
  nativeBuildInputs = [ pkgs.makeWrapper pkgs.crystal pkgs.shards ];
  postInstall = ''
    shards build --production
    rm -rf $target/* $target/.*
    cp -r bin $target/bin
    echo "$target/bin/${pluginName} load-config" > $target/${rtpFilePath}
    chmod +x $target/${rtpFilePath}
    wrapProgram $target/${rtpFilePath} \
      --prefix PATH : ${with pkgs; lib.makeBinPath (
        [ gawk ] ++ lib.optionals stdenv.isDarwin [ reattach-to-user-namespace ]
      )}
  '';
}
```
