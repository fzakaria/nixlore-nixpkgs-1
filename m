From: "Nephty" <Nephty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghmap: 1.0.2 -> 1.0.3
Date: Fri, 30 May 2025 08:31:31 +0000
Message-ID: <412271.c2921611835@nixpkgs.nixlore.dev>
In-Reply-To: <412271@nixpkgs.nixlore.dev>
References: <412271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412271#issuecomment-2921611835
X-GitHub-Login: Nephty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I can't use ~ in the paths to files (but it works with absolute paths)
2. The progress bar of step 0 remains at 0/1, step 1 and 2 execute properly and the program exits normally
3. `--disable-progress-bar` does not hide the progress bar of step 0
4. I also can't seem to get the version of the program with `-v` or `--version`

Commands & outputs for convenience :

1.
```
[nix-shell:~/.cache/nixpkgs-review/pr-412271]$ ghmap --raw-events=~/directory/example-data.json --output-actions=~/directory/example-actions-out.json --output-activities=~/directory/example-activities-out.json
Step 0: Preprocessing events...
Mapping events to actions: 0event [00:00, ?event/s]
An error occurred: [Errno 2] No such file or directory: '~/directory/example-actions-out.json'

[nix-shell:~/.cache/nixpkgs-review/pr-412271]$ ls ~/directory | grep example
.rw-r--r--     0 user 30 mai 10:16  example-actions-out.json
.rw-r--r--     0 user 30 mai 10:16  example-activities-out.json
.rw-r--r--   70k user 30 mai 10:14  example-data.json
```
2.
```
[nix-shell:~/.cache/nixpkgs-review/pr-412271]$ ghmap --raw-events=/home/user/directory/example-data.json --output-actions=/home/user/directory/example-actions-out.json --output-activities=/home/user/directory/example-activities-out.json
Step 0: Preprocessing events...
Processing event file:   0%|                                                                     | 0/1 [00:00<?, ?it/s]
Mapping events to actions: 100%|██████████████████████████████████████████████████| 27/27 [00:00<00:00, 8666.58event/s]
Step 1 completed. Actions saved to: /home/user/directory/example-actions-out.json
Mapping actions to activities: 100%|█████████████████████████████████████████████| 21/21 [00:00<00:00, 22242.52group/s]
Step 2 completed. Activities saved to: /home/user/directory/example-activities-out.json
```
3.
```
[nix-shell:~/.cache/nixpkgs-review/pr-412271]$ ghmap --raw-events=/home/user/directory/example-data.json --output-actions=/home/user/directory/example-actions-out.json --output-activities=/home/user/directory/example-activities-out.json  --disable-progress-bar
Step 0: Preprocessing events...
Processing event file:   0%|                                                                     | 0/1 [00:00<?, ?it/s]
Step 1 completed. Actions saved to: /home/user/directory/example-actions-out.json
Step 2 completed. Activities saved to: /home/user/directory/example-activities-out.json
```
4.
```
[nix-shell:~/.cache/nixpkgs-review/pr-412271]$ ghmap -v
usage: ghmap [-h] --raw-events RAW_EVENTS --output-actions OUTPUT_ACTIONS --output-activities OUTPUT_ACTIVITIES
             [--actors-to-remove [ACTORS_TO_REMOVE ...]] [--repos-to-remove [REPOS_TO_REMOVE ...]]
             [--orgs-to-remove [ORGS_TO_REMOVE ...]] [--disable-progress-bar]
             [--custom-action-mapping CUSTOM_ACTION_MAPPING] [--custom-activity-mapping CUSTOM_ACTIVITY_MAPPING]
ghmap: error: the following arguments are required: --raw-events, --output-actions, --output-activities

[nix-shell:~/.cache/nixpkgs-review/pr-412271]$ ghmap --version
usage: ghmap [-h] --raw-events RAW_EVENTS --output-actions OUTPUT_ACTIONS --output-activities OUTPUT_ACTIVITIES
             [--actors-to-remove [ACTORS_TO_REMOVE ...]] [--repos-to-remove [REPOS_TO_REMOVE ...]]
             [--orgs-to-remove [ORGS_TO_REMOVE ...]] [--disable-progress-bar]
             [--custom-action-mapping CUSTOM_ACTION_MAPPING] [--custom-activity-mapping CUSTOM_ACTIVITY_MAPPING]
ghmap: error: the following arguments are required: --raw-events, --output-actions, --output-activities
```
