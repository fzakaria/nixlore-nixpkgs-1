From: "hohmannr" <hohmannr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running `dbt init` in nix shell fails due to file permissions.
Date: Sat, 22 Jun 2024 17:42:17 +0000
Message-ID: <321808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321808
X-GitHub-Login: hohmannr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running `nix-shell` with the package `dbt` and then initializing a dbt project with `dbt init` it fails with the following error:

```
17:32:56  Running with dbt=1.7.13
Enter a name for your project (letters, digits, underscore): test
17:32:58  Encountered an error:
[Errno 13] Permission denied: 'dbt_project.yml'
17:32:58  Traceback (most recent call last):
  File "/nix/store/632m9n7b5pcd7vx5d189bjrmcwkk20j4-python3.11-dbt-core-1.7.13/lib/python3.11/site-packages/dbt/cli/requires.py", line 91, in wrapper
    result, success = func(*args, **kwargs)
                      ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/632m9n7b5pcd7vx5d189bjrmcwkk20j4-python3.11-dbt-core-1.7.13/lib/python3.11/site-packages/dbt/cli/requires.py", line 76, in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/632m9n7b5pcd7vx5d189bjrmcwkk20j4-python3.11-dbt-core-1.7.13/lib/python3.11/site-packages/dbt/cli/main.py", line 515, in init
    results = task.run()
              ^^^^^^^^^^
  File "/nix/store/632m9n7b5pcd7vx5d189bjrmcwkk20j4-python3.11-dbt-core-1.7.13/lib/python3.11/site-packages/dbt/task/init.py", line 340, in run
    self.create_new_project(project_name, profile_name)
  File "/nix/store/632m9n7b5pcd7vx5d189bjrmcwkk20j4-python3.11-dbt-core-1.7.13/lib/python3.11/site-packages/dbt/task/init.py", line 285, in create_new_project
    with open("dbt_project.yml", "w") as f:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: 'dbt_project.yml
```
When checking the directory with `ls -lavh` this is the result:

```
dr-xr-xr-x 1 rapha rapha  146 Jan  1  1970 my_demo_project
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p dbt`
2. `dbt init my_demo_project`

### Expected behavior
Should create the project as expected and not error out.

### Notify maintainers

@mausch
@tjni

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/i1p0gshica1cnyzj5yc7hn342j3vws53-nix-info
copying path '/nix/store/i1p0gshica1cnyzj5yc7hn342j3vws53-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.0`
 - nixpkgs: `/home/rapha/.nix-defexpr/channels/nixpkgs
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321808
