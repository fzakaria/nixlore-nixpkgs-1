From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4-mono : dotnet-sdk_6 is EOL (marked insecure)
Date: Sun, 22 Dec 2024 18:27:10 +0000
Message-ID: <365975.c2558548285@nixpkgs.nixlore.dev>
In-Reply-To: <365975@nixpkgs.nixlore.dev>
References: <365975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365975#issuecomment-2558548285
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It certainly would be an option, however, it'd be overwritten on the next fetch-deps run.

It won't be if you remove `dotnet-sdk_6.packages` from the build inputs.  In that case `fetch-deps` will add them.

In the past we've discussed breaking down `dotnet-sdk.packages` into either individual packages, or logically based on what's used for certain operations (targeting, publishing, AOT, etc).  This is a good example of something where pulling in all the packages is overkill.
