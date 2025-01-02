From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working
Date: Thu, 02 Jan 2025 18:27:30 +0000
Message-ID: <353882.c2568192168@nixpkgs.nixlore.dev>
In-Reply-To: <353882@nixpkgs.nixlore.dev>
References: <353882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353882#issuecomment-2568192168
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package curl-cffi 0.7.2 has indeed been [yanked](https://pypi.org/project/curl-cffi/#history) due to serious bugs. This issue in yt-dlp can be fixed by downgrading curl-cffi to 0.7.1, or by upgrading curl-cffi to 0.7.4 (the latest stable release).

If upgrading is preferred, the following patch is necessary to resolve an import error in yt-dlp: https://github.com/NixOS/nixpkgs/pull/370324

(No patch to yt-dlp is needed if curl-cffi is downgraded to to 0.7.1.)
