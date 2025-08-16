From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: 2.4.0 upgrade broken
Date: Sat, 16 Aug 2025 16:22:49 +0000
Message-ID: <402135.c3193767038@nixpkgs.nixlore.dev>
In-Reply-To: <402135@nixpkgs.nixlore.dev>
References: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135#issuecomment-3193767038
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI:
  [https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=287954](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=287954)
  [https://github.com/opnsense/tools/commit/a631e759f7](https://github.com/opnsense/tools/commit/a631e759f7)

> Since version 2.5.2, the Netdata package (net-mgmt/netdata) no longer includes the Dashboard (web interface) files in /usr/local/share/netdata/web. As a result, accessing http://localhost:19999/ (as described in the pkg install instructions) returns the error:
> File does not exist, or is not accessible
> 
> I initially thought this was a packaging mistake, but the issue persists across multiple releases. Reviewing the package options, I noticed that the DASHBOARD option is set to off by default, which prevents the web interface from being installed. This is unexpected, as the web dashboard is a core feature of Netdata.
> 
> Steps to reproduce:
> - Install Netdata via pkg install netdata
> - Try to access http://localhost:19999/
> - Observe the error and the absence of dashboard files in /usr/local/share/netdata/web
> 
> Expected behavior:
> - The Netdata web dashboard should be available after a default installation via pkg, as documented.
> 
> Actual behavior:
> - Dashboard files are missing, and the web interface is inaccessible.
> 
> Suggestion:
> Please consider enabling the DASHBOARD option by default in the pkg build, or clarify in the documentation that users must build from ports with this option enabled to access the web interface.
