From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: apple-color-emoji
Date: Thu, 07 May 2026 12:48:05 +0000
Message-ID: <261100.c4397226867@nixpkgs.nixlore.dev>
In-Reply-To: <261100@nixpkgs.nixlore.dev>
References: <261100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261100#issuecomment-4397226867
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That overlay is wrong. You should always use the `final` nixpkgs instance to `callPackage`; don't inject a new nixpkgs instance.

Also `flake = false;` is a massive code smell, just use a regular fetcher, or `npins` to manage hashes for you...

The module is also one line and unnecessary.
