From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/loki: Added Loki scalable deployment mode testcase
Date: Mon, 18 Aug 2025 16:42:44 +0000
Message-ID: <313189.rc2282924391@nixpkgs.nixlore.dev>
In-Reply-To: <313189.patch.d025822a3c6a@nixpkgs.nixlore.dev>
References: <313189@nixpkgs.nixlore.dev> <313189.patch.d025822a3c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313189#discussion_r2282924391
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/loki/default.nix b/nixos/tests/loki/default.nix
> @@ -0,0 +1,6 @@
> +{ runTest }:
> +
> +{
> +  standalone = runTest ./standalone.nix;
> +  ssd = runTest ./ssd.nix;

This test looks broken:
```
read # [  238.803936] loki[937]: level=error ts=2025-08-18T16:41:15.923725893Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  238.900562] loki[937]: level=error ts=2025-08-18T16:41:16.06238793Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  239.100898] loki[937]: level=error ts=2025-08-18T16:41:16.253756106Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  239.700635] loki[937]: level=error ts=2025-08-18T16:41:16.842703026Z caller=ring_watcher.go:56 component=querier component=querier-scheduler-worker msg="error getting addresses from ring" err="at least 1 healthy replica required, could only find 0 - unhealthy instances: 10.0.2.15:9095"
read # [  240.301037] loki[937]: level=error ts=2025-08-18T16:41:17.446715826Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  240.401058] loki[937]: level=error ts=2025-08-18T16:41:17.557993935Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  240.601561] loki[937]: level=error ts=2025-08-18T16:41:17.746104715Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  241.300586] loki[937]: level=error ts=2025-08-18T16:41:18.400852455Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  242.601306] loki[937]: level=error ts=2025-08-18T16:41:19.70544843Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
write # [  223.922415] loki[938]: level=info ts=2025-08-18T16:41:20.131051407Z caller=recalculate_owned_streams.go:49 msg="starting recalculate owned streams job"
write # [  223.924704] loki[938]: level=info ts=2025-08-18T16:41:20.131120969Z caller=recalculate_owned_streams.go:52 msg="completed recalculate owned streams job"
read # [  242.701305] loki[937]: level=error ts=2025-08-18T16:41:19.842202682Z caller=ring_watcher.go:56 component=querier component=querier-scheduler-worker msg="error getting addresses from ring" err="at least 1 healthy replica required, could only find 0 - unhealthy instances: 10.0.2.15:9095"
write # [  224.022897] loki[938]: level=info ts=2025-08-18T16:41:20.206472166Z caller=memberlist_client.go:552 msg="initiating cleanup of obsolete entries"
read # [  243.400339] loki[937]: level=error ts=2025-08-18T16:41:20.517408889Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  243.404323] loki[937]: level=error ts=2025-08-18T16:41:20.533069538Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  243.701517] loki[937]: level=error ts=2025-08-18T16:41:20.864137593Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  243.801255] loki[937]: level=error ts=2025-08-18T16:41:20.961244069Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  244.401131] loki[937]: level=error ts=2025-08-18T16:41:21.504943617Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  244.700678] loki[937]: level=error ts=2025-08-18T16:41:21.830209538Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  245.501776] loki[937]: level=error ts=2025-08-18T16:41:22.663028234Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  245.700803] loki[937]: level=error ts=2025-08-18T16:41:22.841897615Z caller=ring_watcher.go:56 component=querier component=querier-scheduler-worker msg="error getting addresses from ring" err="at least 1 healthy replica required, could only find 0 - unhealthy instances: 10.0.2.15:9095"
backend # [  271.798989] loki[949]: level=info ts=2025-08-18T16:41:23.804974204Z caller=memberlist_client.go:552 msg="initiating cleanup of obsolete entries"
read # [  246.200326] loki[937]: level=error ts=2025-08-18T16:41:23.352353274Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  247.100640] loki[937]: level=error ts=2025-08-18T16:41:24.20194142Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  247.400887] loki[937]: level=error ts=2025-08-18T16:41:24.555731357Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  247.701132] loki[937]: level=error ts=2025-08-18T16:41:24.84195265Z caller=ring_watcher.go:56 component=frontend-scheduler-worker msg="error getting addresses from ring" err="at least 1 healthy replica required, could only find 0 - unhealthy instances: 10.0.2.15:9095"
read # [  247.900648] loki[937]: level=error ts=2025-08-18T16:41:25.016170044Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  248.000592] loki[937]: level=error ts=2025-08-18T16:41:25.147626416Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  248.400675] loki[937]: level=error ts=2025-08-18T16:41:25.590282116Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  248.701126] loki[937]: level=error ts=2025-08-18T16:41:25.841958237Z caller=ring_watcher.go:56 component=querier component=querier-scheduler-worker msg="error getting addresses from ring" err="at least 1 healthy replica required, could only find 0 - unhealthy instances: 10.0.2.15:9095"
read # [  249.101335] loki[937]: level=error ts=2025-08-18T16:41:26.257149833Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  249.300997] loki[937]: level=error ts=2025-08-18T16:41:26.419240545Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  249.901090] loki[937]: level=error ts=2025-08-18T16:41:27.027221727Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  250.301205] loki[937]: level=error ts=2025-08-18T16:41:27.497127539Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  251.401534] loki[937]: level=error ts=2025-08-18T16:41:28.546118403Z caller=scheduler_processor.go:111 component=querier msg="error processing requests from scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForQuerier" addr=10.0.2.15:9095
read # [  251.700645] loki[937]: level=error ts=2025-08-18T16:41:28.842602173Z caller=ring_watcher.go:56 component=querier component=querier-scheduler-worker msg="error getting addresses from ring" err="at least 1 healthy replica required, could only find 0 - unhealthy instances: 10.0.2.15:9095"
read # [  252.100387] loki[937]: level=error ts=2025-08-18T16:41:29.204385864Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  252.103428] loki[937]: level=error ts=2025-08-18T16:41:29.237118795Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
read # [  252.201355] loki[937]: level=error ts=2025-08-18T16:41:29.345321374Z caller=frontend_scheduler_worker.go:249 msg="error sending requests to scheduler" err="rpc error: code = Unimplemented desc = unknown service schedulerpb.SchedulerForFrontend" addr=10.0.2.15:9095
^Cerror: interrupted by the user
```
