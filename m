From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Tue, 12 Mar 2024 16:03:09 +0000
Message-ID: <295040.c1992010627@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1992010627
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JSON files sgtm.
For the environment variables, the C representation by definition preserves structure and can be written without any escaping.
Bash variables do have more structure, but it has no native JSON support, so this part of the interface needs to be optional (to allow bootstrapping, and more minimal derivations if so desired).

Why do you think Nix has to define "build step" for us? What prevents us from defining it ourselves through Nix expressions?
