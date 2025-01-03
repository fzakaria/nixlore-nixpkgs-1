From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.73.5 -> 0.74.1
Date: Fri, 03 Jan 2025 01:24:42 +0000
Message-ID: <370411.c2568585622@nixpkgs.nixlore.dev>
In-Reply-To: <370411@nixpkgs.nixlore.dev>
References: <370411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370411#issuecomment-2568585622
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scriptkiddi seems this one failed, because the update of the current nixpkgs branch failed:

```
z056jwzahj-nixpkgs-merge-bot[671739]: error: update_ref failed for ref 'HEAD': cannot lock ref 'HEAD': Unable to create '/var/lib/nixpkgs-merge-bot/nixpkgs/.git/HEAD.lock': File exists.
z056jwzahj-nixpkgs-merge-bot[671739]: Another git process seems to be running in this repository, e.g.
z056jwzahj-nixpkgs-merge-bot[671739]: an editor opened by 'git commit'. Please make sure all processes
z056jwzahj-nixpkgs-merge-bot[671739]: are terminated then try again. If it still fails, a git process
z056jwzahj-nixpkgs-merge-bot[671739]: may have crashed in this repository earlier:
z056jwzahj-nixpkgs-merge-bot[671739]: remove the file manually to continue.
z056jwzahj-nixpkgs-merge-bot[446588]: ERROR: internal error
z056jwzahj-nixpkgs-merge-bot[446588]: Traceback (most recent call last):
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/webhook/handler.py", line 102, in do_POST
z056jwzahj-nixpkgs-merge-bot[446588]:     self.process_event(body)
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/webhook/handler.py", line 75, in process_event
z056jwzahj-nixpkgs-merge-bot[446588]:     resp = handler(payload, self.settings)
z056jwzahj-nixpkgs-merge-bot[446588]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/webhook/issue_comment.py", line 48, in issue_comment
z056jwzahj-nixpkgs-merge-bot[446588]:     return process_comment(issue, settings)
z056jwzahj-nixpkgs-merge-bot[446588]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/webhook/issue_comment.py", line 36, in process_comment
z056jwzahj-nixpkgs-merge-bot[446588]:     return merge_command(issue, settings)
z056jwzahj-nixpkgs-merge-bot[446588]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/commands/merge.py", line 90, in merge_command
z056jwzahj-nixpkgs-merge-bot[446588]:     check, decline_reasons_strategy = merge_stragy.run(
z056jwzahj-nixpkgs-merge-bot[446588]:                                       ^^^^^^^^^^^^^^^^^
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/merging_strategies/maintainer_update.py", line 38, in run
z056jwzahj-nixpkgs-merge-bot[446588]:     maintainers = get_package_maintainers(self.settings, Path(filename))
z056jwzahj-nixpkgs-merge-bot[446588]:                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/nix/nix_utils.py", line 47, in get_package_maintainers
z056jwzahj-nixpkgs-merge-bot[446588]:     checkout_newest_master(settings.repo_path)
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/7swlv5rkb86iwqlw67dji5fvi99ajfd2-nixpkgs-merge-bot/lib/python3.12/site-packages/nixpkgs_merge_bot/git.py", line 24, in checkout_newest_master
z056jwzahj-nixpkgs-merge-bot[446588]:     subprocess.run(["git", "reset", "--hard", "origin/master"], cwd=folder, check=True)
z056jwzahj-nixpkgs-merge-bot[446588]:   File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 571, in run
z056jwzahj-nixpkgs-merge-bot[446588]:     raise CalledProcessError(retcode, process.args,
z056jwzahj-nixpkgs-merge-bot[446588]: subprocess.CalledProcessError: Command '['git', 'reset', '--hard', 'origin/master']' returned non-zero exit status 1.
z056jwzahj-nixpkgs-merge-bot[446588]:  - - [03/Jan/2025 01:13:57] code 500, message Internal Server Error
```

running `git fetch origin` & `git reset --hard origin/master` manually in the mentioned folder worked, so I guess we need some form of locking or retrying :)
