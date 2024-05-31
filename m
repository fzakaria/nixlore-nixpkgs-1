From: "adrianmgg" <adrianmgg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tubeup: cannot launch due to `TypeError: 'module' object is not callable`
Date: Fri, 31 May 2024 01:43:45 +0000
Message-ID: <311257.c2141095196@nixpkgs.nixlore.dev>
In-Reply-To: <311257@nixpkgs.nixlore.dev>
References: <311257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311257#issuecomment-2141095196
X-GitHub-Login: adrianmgg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patching tubeup's `pyproject.toml` to reference the `main` function instead of the overall `__main__` module fixes it (though idk whether that's the right way to go about fixing this or if it's supposed to work fine with just `__main__` and this is from a bug elsewhere :shrug:)
```nix
pkgs.python312Packages.tubeup
/* $ tubeup
Traceback (most recent call last):
  File "/nix/store/jlm90dd1jaslf1q8aqpr5cih04aw7m75-python3.12-tubeup-2023.9.19/bin/.tubeup-wrapped", line 9, in <module>
    sys.exit(__main__())
             ^^^^^^^^^^
TypeError: 'module' object is not callable
*/


(pkgs.python312Packages.tubeup.overrideAttrs (finalAttrs: previousAttrs: {
  postPatch = ''
    substituteInPlace pyproject.toml --replace-fail $'[project.scripts]\ntubeup = "tubeup:__main__"' $'[project.scripts]\ntubeup = "tubeup:__main__.main"'
  '';
}))
/* $ tubeup
Usage:
  tubeup <url>... [--username <user>] [--password <pass>]
                  [--metadata=<key:value>...]
                  [--cookies=<filename>]
                  [--proxy <prox>]
                  [--quiet] [--debug]
                  [--use-download-archive]
                  [--output <output>]
                  [--ignore-existing-item]
  tubeup -h | --help
  tubeup --version
*/
```
```diff
diff --git a/pyproject.toml b/pyproject.toml
index bd9db5f..510300d 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -16,7 +16,7 @@ dependencies = [
 ]
 
 [project.scripts]
-tubeup = "tubeup:__main__"
+tubeup = "tubeup:__main__.main"
 
 [tool.setuptools.dynamic]
 version = {attr = "tubeup.__version__"}
```
