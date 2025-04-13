From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kopia-ui: unable to open repository:"rclone": executable file not found in $PATH
Date: Sun, 13 Apr 2025 15:19:12 +0000
Message-ID: <398298.c2799994059@nixpkgs.nixlore.dev>
In-Reply-To: <398298@nixpkgs.nixlore.dev>
References: <398298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398298#issuecomment-2799994059
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be a straight-forward fix, just adding `rclone` to the deps.

I don't have an rclone remote, so could you test this for me by using an override? `pkgs.kopia-ui.overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ pkgs.rclone ];`
