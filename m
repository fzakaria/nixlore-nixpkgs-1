From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: code-cursor for linux-arm64
Date: Sat, 21 Dec 2024 02:00:21 +0000
Message-ID: <366777.c2557950056@nixpkgs.nixlore.dev>
In-Reply-To: <366777@nixpkgs.nixlore.dev>
References: <366777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366777#issuecomment-2557950056
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go ahead and post. Here's what I've tried so far:

1. `curl` from `todesktop.com`. Works, as long as we have the API key for, e.g. x86_64-linux. But has the "disappearing builds" problem when a new release comes out and thus breaks regularly when people update their systems. (It also feels kludgy as anything.)
2. `curl` from `https://downloader.cursor.sh/linux/appImage/x64` (for example). Pros: Gives me a package with the version number and everything. Cons: the same URL's output can change over time which breaks nixpkgs builds.
3. `curl` from `https://api2.cursor.sh/updates/download-latest\?os\=linux` to get an explicit download URL. Great! Now I have a URL that will give me consistent results, unless `download-latest` returns a missing URL. Also, not great -- I have to unpack it and root around in the files to get the version number. Will break if the updates change format (unlike an AppImage).

An ideal setup would be:

1. `GET https://downloader.cursor.sh/linux/appImage/x64?url=1` (for example) returns a path for a direct download (that includes the version in its name). It's OK if that triggers a redirect (curl can intercept that and give me the URL). It's OK if that 404s for superseded builds, at least it's telling me up front it's no longer valid. (As opposed to downloading and discovering you've been handed something you didn't expect.)
2. Or, better, `GET https://downloader.cursor.sh/linux/appImage/x64/releases.json` (or make it a URL parameter) returns a list of releases and their URLs. 

Having consistent, versioned downloads is table stakes for a lot of businesses.
