From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Wed, 05 Jun 2024 23:33:54 +0000
Message-ID: <317311.c2151124456@nixpkgs.nixlore.dev>
In-Reply-To: <317311@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#issuecomment-2151124456
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm keen to get RabbitMQ 3.13 going, so I've overlaid `nixpkgs-master#rabbitmq-server` over nixos-24.05 but it crashes straight away:

`journalctl -u rabbitmq.service`
<pre>`Jun 06 11:12:38 delson systemd[1]: Starting RabbitMQ Server...
Jun 06 11:12:39 delson rabbitmq-server[566680]: =INFO REPORT==== 6-Jun-2024::11:12:39.032039 ===
Jun 06 11:12:39 delson rabbitmq-server[566680]:     alarm_handler: {set,{system_memory_high_watermark,[]}}
Jun 06 11:12:39 delson rabbitmq-server[566680]: =ERROR REPORT==== 6-Jun-2024::11:12:39.035464 ===
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** Generic server disksup terminating
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** Last message in was timeout
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** When Server state == [{data,[{"OS",{unix,linux}},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                 {"Timeout",1800000},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                 {"Threshold",80},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                 {"DiskData",[]}]}]
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** Reason for termination ==
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** {badarg,[{erlang,port_close,
Jun 06 11:12:39 delson rabbitmq-server[566680]:                     [#Port<0.4>],
Jun 06 11:12:39 delson rabbitmq-server[566680]:                     [{error_info,#{module => erl_erts_errors}}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {disksup,terminate,2,[{file,"disksup.erl"},{line,205}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {gen_server,try_terminate,3,[{file,"gen_server.erl"},{line,1143}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {gen_server,terminate,10,[{file,"gen_server.erl"},{line,1339}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {proc_lib,init_p_do_apply,3,[{file,"proc_lib.erl"},{line,241}]}]}
Jun 06 11:12:39 delson rabbitmq-server[566680]: =CRASH REPORT==== 6-Jun-2024::11:12:39.041553 ===
Jun 06 11:12:39 delson rabbitmq-server[566680]:   crasher:
Jun 06 11:12:39 delson rabbitmq-server[566680]:     initial call: disksup:init/1
Jun 06 11:12:39 delson rabbitmq-server[566680]:     pid: <0.127.0>
Jun 06 11:12:39 delson rabbitmq-server[566680]:     registered_name: disksup
Jun 06 11:12:39 delson rabbitmq-server[566680]:     exception error: bad argument
Jun 06 11:12:39 delson rabbitmq-server[566680]:       in function  port_close/1
Jun 06 11:12:39 delson rabbitmq-server[566680]:          called as port_close(#Port<0.4>)
Jun 06 11:12:39 delson rabbitmq-server[566680]:       in call from disksup:terminate/2 (disksup.erl, line 205)
Jun 06 11:12:39 delson rabbitmq-server[566680]:       in call from gen_server:try_terminate/3 (gen_server.erl, line 1143)
Jun 06 11:12:39 delson rabbitmq-server[566680]:       in call from gen_server:terminate/10 (gen_server.erl, line 1339)
Jun 06 11:12:39 delson rabbitmq-server[566680]:     ancestors: [os_mon_sup,<0.125.0>]
Jun 06 11:12:39 delson rabbitmq-server[566680]:     message_queue_len: 0
Jun 06 11:12:39 delson rabbitmq-server[566680]:     messages: []
Jun 06 11:12:39 delson rabbitmq-server[566680]:     links: [<0.126.0>]
Jun 06 11:12:39 delson rabbitmq-server[566680]:     dictionary: []
Jun 06 11:12:39 delson rabbitmq-server[566680]:     trap_exit: true
Jun 06 11:12:39 delson rabbitmq-server[566680]:     status: running
Jun 06 11:12:39 delson rabbitmq-server[566680]:     heap_size: 4185
Jun 06 11:12:39 delson rabbitmq-server[566680]:     stack_size: 28
Jun 06 11:12:39 delson rabbitmq-server[566680]:     reductions: 12114
Jun 06 11:12:39 delson rabbitmq-server[566680]:   neighbours:
Jun 06 11:12:39 delson rabbitmq-server[566680]: =SUPERVISOR REPORT==== 6-Jun-2024::11:12:39.068014 ===
Jun 06 11:12:39 delson rabbitmq-server[566680]:     supervisor: {local,os_mon_sup}
Jun 06 11:12:39 delson rabbitmq-server[566680]:     errorContext: child_terminated
Jun 06 11:12:39 delson rabbitmq-server[566680]:     reason: {badarg,[{erlang,port_close,
Jun 06 11:12:39 delson rabbitmq-server[566680]:                              [#Port<0.4>],
Jun 06 11:12:39 delson rabbitmq-server[566680]:                              [{error_info,#{module => erl_erts_errors}}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                      {disksup,terminate,2,[{file,"disksup.erl"},{line,205}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                      {gen_server,try_terminate,3,
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                  [{file,"gen_server.erl"},{line,1143}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                      {gen_server,terminate,10,
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                  [{file,"gen_server.erl"},{line,1339}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                      {proc_lib,init_p_do_apply,3,
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                [{file,"proc_lib.erl"},{line,241}]}]}
Jun 06 11:12:39 delson rabbitmq-server[566680]:     offender: [{pid,<0.127.0>},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                {id,disksup},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                {mfargs,{disksup,start_link,[]}},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                {restart_type,permanent},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                {significant,false},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                {shutdown,2000},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                {child_type,worker}]
Jun 06 11:12:39 delson rabbitmq-server[566680]: =ERROR REPORT==== 6-Jun-2024::11:12:39.072193 ===
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** Generic server disksup terminating
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** Last message in was timeout
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** When Server state == [{data,[{"OS",{unix,linux}},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                 {"Timeout",1800000},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                 {"Threshold",80},
Jun 06 11:12:39 delson rabbitmq-server[566680]:                                 {"DiskData",[]}]}]
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** Reason for termination ==
Jun 06 11:12:39 delson rabbitmq-server[566680]: ** {badarg,[{erlang,port_close,
Jun 06 11:12:39 delson rabbitmq-server[566680]:                     [#Port<0.7>],
Jun 06 11:12:39 delson rabbitmq-server[566680]:                     [{error_info,#{module => erl_erts_errors}}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {disksup,terminate,2,[{file,"disksup.erl"},{line,205}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {gen_server,try_terminate,3,[{file,"gen_server.erl"},{line,1143}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {gen_server,terminate,10,[{file,"gen_server.erl"},{line,1339}]},
Jun 06 11:12:39 delson rabbitmq-server[566680]:             {proc_lib,init_p_do_apply,3,[{file,"proc_lib.erl"},{line,241}]}]}
`</pre>

Is anyone else getting this?
