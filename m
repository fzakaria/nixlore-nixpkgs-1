From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Tue, 27 May 2025 08:17:01 +0000
Message-ID: <403417.c2911606937@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2911606937
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation has explicitly said that `mainProgram` has to be set whenever there is a main executable:
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

`lib.getExe` will raise a warning when `mainProgram` isn't specified explicitly:
https://github.com/NixOS/nixpkgs/blob/master/lib/meta.nix#L404-L444

This best describes why we don't want to rely on `pname`, although it is correct from time to time:
https://discourse.nixos.org/t/lib-getexe-best-practices-discussion-thread/31290/5
