From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Wed, 12 Mar 2025 16:46:09 +0000
Message-ID: <389194.c2718503043@nixpkgs.nixlore.dev>
In-Reply-To: <389194@nixpkgs.nixlore.dev>
References: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194#issuecomment-2718503043
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this issue too and I'm in the progress of bisecting it. It's caused by a recent staging-next merge. I didn't find any dotnet/nuget/fetch-deps related commit messages.

However there's a `curl` bump which may be relevant: b58db91905cb.
https://curl.se/ch/8.12.1.html
https://github.com/curl/curl/issues/16163

cc @NixOS/dotnet
