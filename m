From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unify OpenJDK version schema
Date: Mon, 20 May 2024 19:27:48 +0000
Message-ID: <313209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313209
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216

## Issue description

Currently, many OpenJDK versions follow a schema like:

- `21+35`
- `22+35` Here, `+XX` represents the build number.

While this schema is valid according to Java documentation, it can be confusing.

Here's a proposed revised schema:

- `21-ga`
- `21.0.1-ga`
- `21.0.2-ga` I recommend keeping the `-ga` suffix to clearly indicate versions  that have reached General Availability (GA). This distinction is important  because a version like `21.0.3+8` might be valid, but refers to a different  release than `21.0.3-ga`.

For more details about the Java version schema see:

- https://openjdk.org/jeps/223
- https://docs.oracle.com/en/java/javase/22/docs/api/java.base/java/lang/Runtime.Version.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313209
