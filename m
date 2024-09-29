From: "raas" <raas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openshot-qt does not start: ModuleNotFoundError: No module named 'openshot'
Date: Sun, 29 Sep 2024 15:51:54 +0000
Message-ID: <345314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345314
X-GitHub-Login: raas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p openshot-qt
2. openshot-qt
3. ModuleNotFoundError: No module named 'openshot'

### Expected behavior

openshot should start

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
```bash
$ openshot-qt 
Loaded modules from: /nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt
INFO sentry: No sentry_sdk module detected (error reporting is disabled)
INFO app: ------------------------------------------------
INFO app:             Sun Sep 29 17:51:16 2024            
INFO app:               Starting new session              
ERROR app: OpenShotApp::Import Error
Traceback (most recent call last):
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt/classes/app.py", line 100, in __init__
    from classes import settings, project_data, updates, sentry
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt/classes/project_data.py", line 48, in <module>
    import openshot
ModuleNotFoundError: No module named 'openshot'
Traceback (most recent call last):
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt/launch.py", line 202, in main
    app = OpenShotApp(argv)
          ^^^^^^^^^^^^^^^^^
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt/classes/app.py", line 100, in __init__
    from classes import settings, project_data, updates, sentry
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt/classes/project_data.py", line 48, in <module>
    import openshot
ModuleNotFoundError: No module named 'openshot'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/bin/.openshot-qt-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/gpfhhd1d5sbxgx7j6162f6k920rjbff3-openshot-qt-3.2.1/lib/python3.11/site-packages/openshot_qt/launch.py", line 204, in main
    app.show_errors()
    ^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'show_errors'
INFO app:             OpenShot's session ended            
INFO app:             Sun Sep 29 17:51:16 2024            
INFO app: ================================================
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240926.1925c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345314
