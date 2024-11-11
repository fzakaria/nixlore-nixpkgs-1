From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 11 Nov 2024 01:37:13 +0000
Message-ID: <354543.c2467066567@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2467066567
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. That is what I do in the earlier commits. Later I noticed that there's something like
    ```json
    "An opinionated font for software engineers"
    ```
    among the descriptions. I don't like to waste my time trying to fix them to fit our guidelines (now there are only articles there, but the upstream could add anything they like in the future), so I just put them in `longDescription` instead.

2. Because the script detects only release version changes. I agree that it is not so convenient for manual maintaining. My workaround in my local machine is to make a patch like this:
    ```diff
    diff --git a/pkgs/data/fonts/nerd-fonts/update.js b/pkgs/data/fonts/nerd-fonts/update.js
    index a6de983ebb90..3062be9febd4 100644
    --- a/pkgs/data/fonts/nerd-fonts/update.js
    +++ b/pkgs/data/fonts/nerd-fonts/update.js
    @@ -39,12 +39,7 @@ if (releaseVersion === formerReleaseVersion) {
                 .find(asset => asset.name === font.folderName + ".tar.xz")
                 .browser_download_url;
     
    -        let sha256 = (() => {
    -            let f = std.popen(`nix-prefetch-url ${url} --unpack`, "r");
    -            let result = f.getline();
    -            f.close();
    -            return result;
    -        })();
    +        let sha256 = JSON.parse(std.loadFile(PKGS_INFO_FILENAME)).find(font => font.url === url).sha256;
     
             return ({
                 pname: pname,
    ```
    and
    ```bash
    echo \"placeholder_version\" > release-version.json
    ```
