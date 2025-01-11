From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Sat, 11 Jan 2025 20:20:38 +0000
Message-ID: <372597.c2585396718@nixpkgs.nixlore.dev>
In-Reply-To: <372597@nixpkgs.nixlore.dev>
References: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-2585396718
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you please share a preliminary preview of your existing code? We dont need a readme or similiar, a snippet would be sufficient

i would envision something like this:

```
gemset = nixpkgs.runCommand "gemfile-lock-to-gemset"
           { buildInputs = [ ruby ]; }
           ''
            ruby gemfilelockconverter.rb > $out
           ''
```
