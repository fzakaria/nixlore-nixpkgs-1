From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-sdk_15: init at 15.0
Date: Fri, 11 Oct 2024 12:46:13 +0000
Message-ID: <347862.c2407341713@nixpkgs.nixlore.dev>
In-Reply-To: <347862@nixpkgs.nixlore.dev>
References: <347862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347862#issuecomment-2407341713
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll work on the documentation this weekend. @emilazy is correct that the script is listing Xcode version. Xcode version and SDK version are loosely coupled. Usually, the Xcode major is one higher than the SDK version, but the minor version is only loosely related. I plan to include a link to https://developer.apple.com/documentation/xcode-release-notes in the stdenv documentation and the SDK readme to help people interpret Xcode versions. The stdenv may also incorporate a table, but I don’t know yet, since it hasn’t been written (and it would need to be maintained).

Regarding the `.tbd` conversion, if we can assume that umbrella frameworks always embed their dependents after 11.0 is made the minimum, it should be possible to refactor the SDK to have an inner SDK that is symlinked into the final SDK. It won’t get rid of the conversion, but it will only happen once per SDK. It would be nice if `find` supported doing `-exec` in parallel (or at least not waiting for the command to finish), but I don’t know of any good alternatives. It may be possible to use `find -print0` and pipe it into `xargs`, but the conversion does a couple of `-exec`s per file for logging purposes.
