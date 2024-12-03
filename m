From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: don't build for EOL sdks
Date: Tue, 03 Dec 2024 07:18:46 +0000
Message-ID: <361048.c2513735947@nixpkgs.nixlore.dev>
In-Reply-To: <361048@nixpkgs.nixlore.dev>
References: <361048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361048#issuecomment-2513735947
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any benefit to building for both net8 and net9? Maybe we should just do net8?

Probably not - we are only installing for net8 anyways, so the net9 build just makes the build longer

> Also, could we do this with `dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];`?

Yup, just tried this and it works - probably better than applying patches. I forced pushed the changes
