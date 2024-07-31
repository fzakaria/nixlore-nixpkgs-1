From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: library
Date: Wed, 31 Jul 2024 20:26:07 +0000
Message-ID: <331227.c2261390625@nixpkgs.nixlore.dev>
In-Reply-To: <331227@nixpkgs.nixlore.dev>
References: <331227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331227#issuecomment-2261390625
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a `FileExistsError: File already exists:` while trying to port this packages:
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pdm-backend,
  hatchling,

  beautifulsoup4,
  feedparser,
  ffmpeg-python,
  ftfy,
  gallery-dl,
  humanize,
  ipython,
  lxml,
  markdown,
  mutagen,
  natsort,
  praw,
  puremagic,
  pysubs2,
  python-dateutil,
  python-mpv-jsonipc,
  regex,
  rich,
  screeninfo,
  sqlite-utils,
  tinytag,
  tabulate,
  yt-dlp,
}:

buildPythonPackage rec {
  pname = "library";
  version = "2.9.008";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "chapmanjacobd";
    repo = "library";
    rev = "refs/tags/v${version}";
    hash = "sha256-OwSGy2j9Axd8FxRTuybzZxJPUukqHmq3x2WwNuKH6Fg=";
  };

  build-system = [ pdm-backend hatchling ];

  preConfigure = ''
    mkdir -p .github
    touch .github/{README.md,LICENSE}
  '';

  dependencies = [
    beautifulsoup4
    feedparser
    ffmpeg-python
    ftfy
    gallery-dl
    humanize
    ipython
    lxml
    markdown
    mutagen
    natsort
    praw
    puremagic
    pysubs2
    python-dateutil
    python-mpv-jsonipc
    regex
    rich
    screeninfo
    sqlite-utils
    tabulate
    tinytag
    yt-dlp
  ];

  meta = {
    description = "80+ CLI tools to build, browse, and blend your media library";
    maintainers = with lib.maintainers; [ sigmanificient ];
  };
}
```
