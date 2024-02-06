From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt: 1.35.1 -> 1.35.2
Date: Tue, 06 Feb 2024 22:06:04 +0000
Message-ID: <285931.c1930831429@nixpkgs.nixlore.dev>
In-Reply-To: <285931@nixpkgs.nixlore.dev>
References: <285931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285931#issuecomment-1930831429
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @mweinelt ,
sorry to ping you in a merged PR, but what was the reason to change the service `Type` to `notify`?

I have deployed the 1.35.2 version of zigbee2mqtt. The `zigbee2mqtt.service` unit is stuck in `activating` state and after some time it timeouts and restarts - it's actually never started.

```
...
Feb 06 23:01:49 hass zigbee2mqtt[5058]: Zigbee2MQTT:info  2024-02-06 23:01:49: Zigbee2MQTT started!
...
Feb 06 23:03:12 hass systemd[1]: zigbee2mqtt.service: start operation timed out. Terminating.                                                                                                                                                 
Feb 06 23:03:12 hass zigbee2mqtt[5058]: Zigbee2MQTT:info  2024-02-06 23:03:12: MQTT publish: topic 'zigbee2mqtt/bridge/state', payload 'offline'                                                                                              
Feb 06 23:03:12 hass zigbee2mqtt[5058]: Zigbee2MQTT:info  2024-02-06 23:03:12: Disconnecting from MQTT server
Feb 06 23:03:12 hass zigbee2mqtt[5058]: Zigbee2MQTT:info  2024-02-06 23:03:12: Stopping zigbee-herdsman...
Feb 06 23:03:12 hass zigbee2mqtt[5058]: Zigbee2MQTT:info  2024-02-06 23:03:12: Stopped zigbee-herdsman
Feb 06 23:03:12 hass zigbee2mqtt[5058]: Zigbee2MQTT:info  2024-02-06 23:03:12: Stopped Zigbee2MQTT
Feb 06 23:03:12 hass systemd[1]: zigbee2mqtt.service: Failed with result 'timeout'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit zigbee2mqtt.service has entered the 'failed' state with result 'timeout'.
Feb 06 23:03:12 hass systemd[1]: Failed to start Zigbee2mqtt Service.
░░ Subject: A start job for unit zigbee2mqtt.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit zigbee2mqtt.service has finished with a failure.
░░ 
░░ The job identifier is 4055 and the job result is failed.
Feb 06 23:03:12 hass systemd[1]: zigbee2mqtt.service: Consumed 2.792s CPU time, 121.0M memory peak, read 0B from disk, written 40.0K to disk, received 398.2K IP traffic, sent 153.8K IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit zigbee2mqtt.service completed and consumed the indicated resources.
```

If I run the zigbee2mqtt manually under the zigbee2mqtt user, everything seems to work properly.

My current workaround is to set the service type back to `simple`.

```
systemd.services.zigbee2mqtt.serviceConfig.Type = lib.mkForce "simple";
```

Any hints? Should I open a new issue?

Thanks!
