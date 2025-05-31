From: "scribblemaniac" <scribblemaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pencil2d: add ffmpeg dependency; fix build id
Date: Sat, 31 May 2025 01:21:40 +0000
Message-ID: <411080.c2923900748@nixpkgs.nixlore.dev>
In-Reply-To: <411080@nixpkgs.nixlore.dev>
References: <411080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411080#issuecomment-2923900748
X-GitHub-Login: scribblemaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@agvantibo-again Yes I'd be glad to. I was actually going to bring up next!

Pencil2D has several options passed to qmake options which it looks like you've already discovered. We have a page in our developer documentation dedicated to these options here: https://dev.pencil2d.org/build_options.html.

For a release build such as this, these are the things that should be set:
- `CONFIG+=release` (removes debugging symbols)
- `CONFIG+=PENCIL2D_RELEASE` (indicates the type of release to Pencil2D so it can display the version in the correct format)
- `VERSION=<version>`. The version should be 0.7.0.x, with the last number being a build number. I don't think it's important that the build number for a package release matches the build number of the official release. You can see how we derive this version string from the release branch name [here](https://github.com/pencil2d/pencil/blob/a9013b659d3ec6786ea4148c386fe61adad346a2/.github/actions/setup-environment/setup-versions.sh#L3-L9).
- `CONFIG+=GIT`. This enables fetching information from the current git commit. Contrary to what the documentation says, I'm quite certain this works even without `PENCIL2D_NIGHTLY` (which should not be set for a release). Setting this config option will run [these three additional lines](https://github.com/pencil2d/pencil/blob/a9013b659d3ec6786ea4148c386fe61adad346a2/app/app.pro#L213-L215) at the qmake stage of the build. Effectively it is running `git rev-parse HEAD` from the root directory of the repository. Running `git log` in the same way with some formatting options gets the timestamp of the current commit. If you need to fetch the git information before building, you can replace `CONFIG+=GIT` with `DEFINES+=GIT_EXISTS "GIT_CURRENT_SHA1=<git_commit_sha>" "GIT_TIMESTAMP=<git_commit_timestamp>"`. You may need to escape the spaces in that, or use `DEFINES+=` before each definition depending on how what you are using parses arguments.

All these version related flags impact the window title as well as the dialog under Help > About. It should look like this (with different operating system information obviously):
![Pencil2D 0.7.0 Screenshot](https://github.com/user-attachments/assets/6920baea-df4a-40b8-bab4-ec0eeb93a66e)
