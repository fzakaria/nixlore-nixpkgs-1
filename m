From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grocy: errors in nginx log due to non-writeable nix store paths
Date: Sat, 25 Nov 2023 21:45:17 +0000
Message-ID: <269992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269992
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

My nginx logs are almost all "errors" like this and they're not actually errors. These should be suppressed or worked around.
```
nginx[68904]: 2023/11/25 22:02:37 [error] 68904#68904: *40 FastCGI sent in stderr: "PHP message: PHP Warning:  Directory /nix/store/jiffkp7rj1ydb0fv5qxm3ii1jjgqh6jq-grocy-3.3.2/public/../data/viewcache not writable, please chmod to 777 in /nix/store/jiffkp7rj1ydb0fv5qxm3ii1jjgqh6jq-grocy-3.3.2/vendor/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 297PHP message: PHP Warning:  Directory /nix/store/jiffkp7rj1ydb0fv5qxm3ii1jjgqh6jq-grocy-3.3.2/public/../data/viewcache not writable, please chmod to 777 in /nix/store/jiffkp7rj1ydb0fv5qxm3ii1jjgqh6jq-grocy-3.3.2/vendor/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 297PHP message: PHP Warning:  Directory /nix/store/jiffkp7rj1ydb0fv5qxm3ii1jjgqh6jq-grocy-3.3.2/public/../data/viewcache not writable, please chmod to 777 in /nix/store/jiffkp7rj1ydb0fv5qxm3ii1jjgqh6jq-grocy-3.3.2/vendor/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 297" while reading response header from upstream, client:
```
### Steps To Reproduce
Steps to reproduce the behavior:

`services.grocy.enable = true`

### Expected behavior
A clear and concise description of what you expected to happen.

Only actual errors in the logs. Non-writeable store paths are to be expected.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

I don't know if this is a general PHP issue (no expertise in that field) or a grocy-specific issue as grocy is the only PHP package I use.

### Notify maintainers

@n0emis @drupol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269992
