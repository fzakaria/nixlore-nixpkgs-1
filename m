From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: fix concurrent jobs cancelling each other
Date: Sat, 12 Jul 2025 17:42:41 +0000
Message-ID: <424613.rc2202841739@nixpkgs.nixlore.dev>
In-Reply-To: <424613.rc2202830086@nixpkgs.nixlore.dev>
References: <424613@nixpkgs.nixlore.dev> <424613.rc2202830086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424613#discussion_r2202841739
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -9,10 +9,6 @@ on:
>    pull_request_target:
>      types: [closed, labeled]
>  
> -concurrency:
> -  group: backport-${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.run_id }}
> -  cancel-in-progress: true

> Job 3 comes in and replaces Job 2 in the queue

Huh?

Firstly, are we talking about **job** queues or workflow **run** queues? IIUC, concurrency groups can be used at either the job level or the workflow level to control jobs or workflow runs respectively.

Secondly, where have you observed that pushing an item onto the queue removes/replaces other queued items that have not started yet? That is __not__ the behaviour I would _expect_ in a concurrency queue.

(Thirdly, we might be using skipped and cancelled interchangeably, but they are distinct things as far as GHA is concerned)
