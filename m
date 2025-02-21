From: "vkryachko" <vkryachko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase tools: 13.30.0 -> 13.31.2
Date: Fri, 21 Feb 2025 20:01:40 +0000
Message-ID: <382118.c2675434975@nixpkgs.nixlore.dev>
In-Reply-To: <382118@nixpkgs.nixlore.dev>
References: <382118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382118#issuecomment-2675434975
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon some review, I've noticed that firebase-tools updated their package.json in the following way:

https://github.com/firebase/firebase-tools/blob/dad1b1a23daaed226ca6dde257c4fcf14acbb4f3/package.json#L260-L268

This resulted in their lock file to contain entries that don't seem to be supported by fetchNpmDeps, the lock file ended up like this:

https://github.com/user-attachments/assets/ee3315a4-fb8c-413a-bb8f-7bd9a36f1c1e

Notice how the link moved into the version. I am not sure why this was reflected in the lock file this way, but it looks like npm does it this way.

I tried running this jq in postPatch:
```
jq '.packages |= map_values(
      if (. | type) == "object" and (.dependencies | type) == "object" then
        .dependencies |= map_values(
          if (. | type) == "object" and (.version | startswith("https"))
          then 
            .resolved = .version | .version |= capture(".*-(?<version>[^-]+)\\.tgz").version
          else 
            .
          end
        )
      else . end)' npm-shrinkwrap.json | sponge npm-shrinkwrap.json
```
But it did not fix the problem. Any ideas on how to overcome this?
