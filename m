From: "esibun" <esibun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Fri, 20 Dec 2024 22:56:38 +0000
Message-ID: <366543.c2557857067@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2557857067
X-GitHub-Login: esibun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release system Grayjay uses is not great for packaging.  I think the only good way to package this would be to use the GitLab and build from source.  Looking at the build script it looks like it requires .NET 8 to build (in addition to the provided dependencies in their README).

Their git repository is here: https://gitlab.futo.org/videostreaming/Grayjay.Desktop

Luckily they do tag releases on GitLab.

Edit: Letting someone more familiar with building dotnet pick this up.  Here's the correct src block; hopefully it saves the next person a few seconds:

```
  src = pkgs.fetchFromGitLab {
    domain = "gitlab.futo.org";
    owner = "videostreaming";
    repo = "Grayjay.Desktop";
    rev = "refs/tags/${version}";
    hash = "sha256-dkX1eJDgyhPSeNuZengon8MMw7UwNM1pP45lQYggqVs=";
    fetchSubmodules = true;
  };
```

- Source Free License 1.1 should be added as a non-free license
- Need to grab the full nuget dependency list
