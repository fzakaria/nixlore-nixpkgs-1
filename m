From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dep-tree: 0.20.3 -> 0.23.0
Date: Wed, 24 Jul 2024 06:56:18 +0000
Message-ID: <329589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329589
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updated from 0.20.3 -> 0.23.0

Unfortunately, I also discovered 2 things.

First, in the update, new tests were added in the cmd directory, and some of these tests are not feasibly patched with nix. A large portion of that test file must be completely rewritten to accomodate. So instead they should be skipped.

Second, that checkFlags cannot be used to skip tests by pattern.

In fact, echoing $checkFlags (which is the variable that is read to get these flags within the source of buildGoModule) shows some odd things.

```nix
  checkFlags = ''-skip=\"TestRoot.*|TestFilesFromArgs.*\"'';
```
When checkFlags is the above, echo $checkFlags prints nothing

```nix
  checkFlags = ''./... -skip=\"TestRoot.*|TestFilesFromArgs.*\"'';
```
When checkFlags is the above, echo $checkFlags prints ./...

```nix
  checkFlags = [ ''-skip "TestRoot.*|TestFilesFromArgs.*"'' ];
```
When checkFlags is the above, echo $checkFlags prints -skip

```nix
  checkFlags = ''-skip="TestRoot.*|TestFilesFromArgs.*" -v'';
```
When checkFlags is the above, echo $checkFlags prints -v

```nix
  checkFlags = ''-skip "TestRoot.*|TestFilesFromArgs.*" -v'';
```
When checkFlags is the above, echo $checkFlags prints -skip -v

```nix
  checkFlags = [ ''-skip=\"TestRoot.*|TestFilesFromArgs.*\"'' ''-v'' ];
```
When checkFlags is the above, echo $checkFlags prints -v

```nix
  checkFlags = ''-skip 'TestRoot.*|TestFilesFromArgs.*' -v'';
```
When checkFlags is the above, echo $checkFlags prints -skip -v

I do not know why.

I had to override checkPhase of buildGoModule.

So, if anyone has a better way, please let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329589
base-commit: 633ae2570ec145a008d7703886e78faa24b9c1bd
