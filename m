From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka v1.3.191 breaks when running print-deps --format classpath
Date: Wed, 07 Aug 2024 17:20:54 +0000
Message-ID: <333029.c2273958205@nixpkgs.nixlore.dev>
In-Reply-To: <333029@nixpkgs.nixlore.dev>
References: <333029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333029#issuecomment-2273958205
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bb v1.3.190 installed in my environment and I get the following results:

| bb version | clojure-tools version in upstream deps.edn | crash | clojure-tools ref in exception |
|--------|--------|--------|--------|
| v1.3.186 | 1.11.1.1413 | Y | [nix-store]...babashka-1.3.190/clojure_tools/clojure-tools-1.11.1.1413.jar |
| v1.3.188 | 1.11.1.1435 | Y | [nix-store]...babashka-1.3.190/clojure_tools/clojure-tools-1.11.1.1435.jar |
| v1.3.189 | 1.11.1.1435 | Y | [nix-store]...babashka-1.3.190/clojure_tools/clojure-tools-1.11.1.1435.jar |
| v1.3.190 | 1.11.2.1446 | N | n/a |

So it appears that babashka reads some environmental variable to try to access clojure-tools under the current babashka store path.

Is that worth fixing? If so, does anyone have an idea how?

Details of test runs

λ nix run github:nixos/nixpkgs/d4cd00c651a0add775216114d42974a39da8aaed#babashka -- print-deps --format classpath 2>&1 | head -2 # v1.3.186
Clojure tools not yet in expected location: /nix/store/bgvczncbcr3gidd8bk38kl1l2a655fn3-babashka-1.3.190/clojure_tools/clojure-tools-1.11.1.1413.jar
Exception in thread "main" java.io.FileNotFoundException: /nix/store/bgvczncbcr3gidd8bk38kl1l2a655fn3-babashka-1.3.190/clojure_tools/TRANSACTION_START (Read-only file system)

λ nix run github:nixos/nixpkgs/1fee681897d23c1978edec0958eee66450cb3b1c#babashka -- print-deps --format classpath 2>&1 | head -2 # v1.3.188
Clojure tools not yet in expected location: /nix/store/bgvczncbcr3gidd8bk38kl1l2a655fn3-babashka-1.3.190/clojure_tools/clojure-tools-1.11.1.1435.jar
Exception in thread "main" java.io.FileNotFoundException: /nix/store/bgvczncbcr3gidd8bk38kl1l2a655fn3-babashka-1.3.190/clojure_tools/TRANSACTION_START (Read-only file system)

λ nix run github:nixos/nixpkgs/00f70f03b71aa39d8c8fa5c6842fe25bd6ed4aa1#babashka -- print-deps --format classpath 2>&1 | head -2 # v1.3.189
Clojure tools not yet in expected location: /nix/store/bgvczncbcr3gidd8bk38kl1l2a655fn3-babashka-1.3.190/clojure_tools/clojure-tools-1.11.1.1435.jar
Exception in thread "main" java.io.FileNotFoundException: /nix/store/bgvczncbcr3gidd8bk38kl1l2a655fn3-babashka-1.3.190/clojure_tools/TRANSACTION_START (Read-only file system)

λ nix run github:nixos/nixpkgs/b9f8dcfaf18d104d436cc1a3e1297c95e1191f8f#babashka -- print-deps --format classpath 2>&1 | head -2 # v1.3.190
src:/home/benny/.gitlibs/libs/babashka/babashka.core/52a6037bd4b632bffffb04394fb4efd0cdab6b1e/src:/home/benny/.m2/repository/babashka/babashka.curl/0.1.2/babashka.curl-0.1.2.jar:/home/
benny/.m2/repository/babashka/fs/0.4.19/fs-0.4.19.jar:/home/benny/.m2/repository/babashka/process/0.5.21/process-0.5.21.jar:[...]
