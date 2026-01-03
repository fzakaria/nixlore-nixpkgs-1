From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sat, 03 Jan 2026 18:36:23 +0000
Message-ID: <343210.c3707265759@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3707265759
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a branch that I can contribute to?

Nothing that’s ready to push, but the update in Nixpkgs shouldn’t be needed. Swift from Xcode or an upstream build for Linux along with a checkout of SwiftPM should be all one needs. This would be research to see how SwiftPM handles the `prebuilts` list in `workspace-state.json`. AFAICT, it’s normally an empty list, but SwiftPM does parse the contents if you put the correct JSON in there. The question is what SwiftPM does with what it parses, how to associate it with a dependency, and how to make SwiftPM use that instead of building the dependency from source. This may require some patching of SwiftPM to do.
