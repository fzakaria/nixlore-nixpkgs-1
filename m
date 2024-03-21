From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptrace: init at 1.6.0-rc.3
Date: Thu, 21 Mar 2024 10:51:35 +0000
Message-ID: <272958.c2011920084@nixpkgs.nixlore.dev>
In-Reply-To: <272958@nixpkgs.nixlore.dev>
References: <272958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272958#issuecomment-2011920084
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is not accepted, here it is a shortcut for using binary:
```nix
uptrace = prev.fetchurl {
  url = "https://github.com/uptrace/uptrace/releases/download/v1.6.3/uptrace_linux_amd64";
  hash = "sha256-7qiqVz8McoVH155DWyDMh6IKdGl9TU4Kfn8WlzYYT9k=";
  executable = true;
  downloadToTemp = true;
  postFetch = "mkdir -p $out/bin; mv $downloadedFile $out/bin/uptrace";
};
```
