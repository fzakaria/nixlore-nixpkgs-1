From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] moonraker (and friends): update, wire up klipper-estimator analysis support
Date: Thu, 13 Mar 2025 16:41:24 +0000
Message-ID: <382068.c2721940066@nixpkgs.nixlore.dev>
In-Reply-To: <382068@nixpkgs.nixlore.dev>
References: <382068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382068#issuecomment-2721940066
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Klipper Estimator currently fails with a Permission denied error
`PermissionError: [Errno 13] Permission denied: '/var/lib/moonraker/tools/klipper_estimator/klipper_estimator_linux'`

Logs:

```
-------------------- Log Start | Thu Mar 13 16:28:42 2025 --------------------
platform: Linux-6.13.5-aarch64-with-glibc2.40
data_path: /var/lib/moonraker
is_default_data_path: False
config_file: /var/lib/moonraker/config/moonraker-temp.cfg
backup_config: None
startup_warnings: []
verbose: False
debug: False
asyncio_debug: False
is_backup_config: False
is_python_package: False
instance_uuid: e062558c25564e6db8da97e9a0b300b2
unix_socket_path: /var/lib/moonraker/comms/moonraker.sock
software_version: ?
log_file: /var/lib/moonraker/logs/moonraker.log
python_version: 3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20241116]
launch_args: /nix/store/i4i6y0p1xlidkhhlkmcnm95wq6rqp3xz-python3-3.12.9-env/bin/python3.12 /nix/store/d190iy452mqr61l2h3clm0n6lqqvr2x9-moonraker-0.9.3-unstable-2025-02-18/lib/moonraker/moonraker.py -d /var/lib/moonraker -c /var/lib/moonraker/config/moonraker-temp.cfg
msgspec_enabled: False
uvloop_enabled: False
2025-03-13 17:28:42,946 [confighelper.py:read_file()] - Configuration File '/var/lib/moonraker/config/moonraker-temp.cfg' parsed, total size: 238 B
2025-03-13 17:28:42,946 [server.py:add_log_rollover_item()] -
#################### Moonraker Configuration ####################

[analysis]
enable_estimator_updates = false
platform = linux

[authorization]
trusted_clients =
        10.0.0.0/24
        localhost

[file_manager]

[machine]
validate_service = false

[server]
host = 127.0.0.1
klippy_uds_address = /run/klipper/api
port = 7125

#################################################################
All Configuration Files:
/var/lib/moonraker/config/moonraker-temp.cfg
#################################################################
2025-03-13 17:28:43,110 [server.py:load_component()] - Component (secrets) loaded
2025-03-13 17:28:43,485 [server.py:load_component()] - Component (template) loaded
2025-03-13 17:28:43,491 [server.py:load_component()] - Component (klippy_connection) loaded
2025-03-13 17:28:44,372 [server.py:load_component()] - Component (application) loaded
2025-03-13 17:28:44,536 [server.py:load_component()] - Component (websockets) loaded
2025-03-13 17:28:44,688 [server.py:add_log_rollover_item()] - Loading Sqlite database provider. Sqlite Version: 3.48.0
2025-03-13 17:28:44,709 [server.py:add_log_rollover_item()] - Unsafe Shutdown Count: 9
2025-03-13 17:28:44,712 [server.py:load_component()] - Component (database) loaded
2025-03-13 17:28:45,237 [server.py:load_component()] - Component (dbus_manager) loaded
2025-03-13 17:28:45,450 [file_manager.py:__init__()] - Using File System Observer: inotify
2025-03-13 17:28:45,463 [server.py:load_component()] - Component (file_manager) loaded
2025-03-13 17:28:45,605 [database.py:register_table()] - Found registered table authorized_users
2025-03-13 17:28:45,607 [authorization.py:__init__()] - Authorization Configuration Loaded
Trusted Clients:
10.0.0.0/24
localhost
CORS Domains:

2025-03-13 17:28:45,611 [server.py:load_component()] - Component (authorization) loaded
2025-03-13 17:28:45,629 [server.py:load_component()] - Component (klippy_apis) loaded
2025-03-13 17:28:45,908 [server.py:add_log_rollover_item()] -
System Info:

***python***
  version: (3, 12, 9, 'final', 0)
  version_string: 3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20241116]

***cpu_info***
  cpu_count: 4
  bits: 64bit
  processor: aarch64
  cpu_desc:
  serial_number:
  hardware_desc:
  model:
  total_memory: 3843576
  memory_units: kB

***sd_info***
  manufacturer_id: 03
  manufacturer: Sandisk
  oem_id: 5344
  product_name: SN128
  product_revision: 8.6
  serial_number: bf4726d1
  manufacturer_date: 10/2024
  capacity: 119.1 GiB
  total_bytes: 127865454592

***distribution***
  name: NixOS 25.05 (Warbler)
  id: nixos
  version: 25.05
  version_parts: {'major': '25', 'minor': '05', 'build_number': ''}
  like:
  codename: warbler
  release_info: {}
  kernel_version: 6.13.5

***virtualization***
  virt_type: none
  virt_identifier: none

***network***

***canbus***

***Allowed Services***
  klipper_mcu
  webcamd
  MoonCord
  KlipperScreen
  moonraker-telegram-bot
  moonraker-obico
  sonar
  crowsnest
  octoeverywhere
  ratos-configurator
2025-03-13 17:28:45,932 [server.py:load_component()] - Component (shell_command) loaded
2025-03-13 17:28:45,932 [machine.py:__init__()] - Using System Provider: systemd_dbus
2025-03-13 17:28:45,939 [server.py:add_log_rollover_item()] - Module libcamera unavailble, import failed
2025-03-13 17:28:45,939 [server.py:load_component()] - Component (machine) loaded
2025-03-13 17:28:45,954 [server.py:load_component()] - Component (data_store) loaded
2025-03-13 17:28:45,975 [proc_stats.py:__init__()] - Unable to find 'vcgencmd', throttle checking disabled
2025-03-13 17:28:45,975 [server.py:load_component()] - Component (proc_stats) loaded
2025-03-13 17:28:45,983 [server.py:load_component()] - Component (job_state) loaded
2025-03-13 17:28:46,008 [server.py:load_component()] - Component (job_queue) loaded
2025-03-13 17:28:46,044 [database.py:register_table()] - Found registered table job_history
2025-03-13 17:28:46,044 [database.py:register_table()] - Found registered table job_totals
2025-03-13 17:28:46,047 [server.py:load_component()] - Component (history) loaded
2025-03-13 17:28:46,101 [server.py:load_component()] - Component (http_client) loaded
2025-03-13 17:28:46,135 [server.py:load_component()] - Component (announcements) loaded
2025-03-13 17:28:46,162 [server.py:load_component()] - Component (webcam) loaded
2025-03-13 17:28:46,177 [server.py:load_component()] - Component (extensions) loaded
2025-03-13 17:28:46,201 [file_manager.py:register_gcode_processor()] - GCode Processor klipper_estimator registered
2025-03-13 17:28:46,203 [server.py:load_component()] - Component (analysis) loaded
2025-03-13 17:28:46,205 [server.py:_initialize_component()] - Performing Component Post Init: [database]
2025-03-13 17:28:46,224 [server.py:_initialize_component()] - Performing Component Post Init: [dbus_manager]
2025-03-13 17:28:46,617 [server.py:_initialize_component()] - Performing Component Post Init: [authorization]
2025-03-13 17:28:46,619 [server.py:_initialize_component()] - Performing Component Post Init: [machine]
2025-03-13 17:28:46,623 [machine.py:validation_init()] - Installation version in database up to date
2025-03-13 17:28:46,987 [machine.py:check_virt_status()] - No Virtualization Detected
2025-03-13 17:28:47,022 [machine.py:_find_public_ip()] - Detected Local IP: 10.0.0.65
2025-03-13 17:28:47,025 [webcam.py:_set_default_host_ip()] - Default public webcam address set: http://10.0.0.65
2025-03-13 17:28:47,092 [server.py:add_log_rollover_item()] -
Systemd unit moonraker.service:
unit_name: moonraker.service
is_default: True
manager: systemd
Properties:
**Requires=['-.mount', 'system.slice', 'sysinit.target']
**After=['system.slice', 'sysinit.target', 'network.target', '-.mount', 'systemd-journald.socket', 'systemd-tmpfiles-setup.service', 'basic.target', 'klipper.service']
**SupplementaryGroups=[]
**EnvironmentFiles=[]
**ExecStart=/nix/store/l6p2hnr35vxvjw3dg4sndb61g49b68yl-unit-script-moonraker-start/bin/moonraker-start
**WorkingDirectory=/var/lib/moonraker
**FragmentPath=/etc/systemd/system/moonraker.service
**Description=Moonraker, an API web server for Klipper
**User=moonraker
2025-03-13 17:28:47,092 [server.py:_initialize_component()] - Performing Component Post Init: [proc_stats]
2025-03-13 17:28:47,092 [server.py:_initialize_component()] - Performing Component Post Init: [history]
2025-03-13 17:28:47,101 [server.py:_initialize_component()] - Performing Component Post Init: [announcements]
2025-03-13 17:28:47,113 [server.py:_initialize_component()] - Performing Component Post Init: [webcam]
2025-03-13 17:28:47,114 [webcam.py:_set_default_host_ip()] - Default public webcam address set: http://10.0.0.65
2025-03-13 17:28:47,119 [server.py:_initialize_component()] - Performing Component Post Init: [klippy_connection]
2025-03-13 17:28:47,120 [server.py:add_log_rollover_item()] -
Systemd unit klipper.service:
unit_name: klipper.service
is_default: True
manager: systemd
Properties:
**Requires=['system.slice', 'sysinit.target', '-.mount']
**After=['systemd-journald.socket', 'systemd-remount-fs.service', '-.mount', 'nix-store.mount', 'network.target', 'sysinit.target', 'system.slice', 'basic.target']
**SupplementaryGroups=['dialout']
**EnvironmentFiles=[]
**ExecStart=/nix/store/7llp75pk67smw556y7577jbr20y074rx-klipper-0.12.0-unstable-2025-02-02/bin/klippy --input-tty=/run/klipper/tty --api-server=/run/klipper/api /var/lib/moonraker/config/printer.cfg
**WorkingDirectory=/nix/store/7llp75pk67smw556y7577jbr20y074rx-klipper-0.12.0-unstable-2025-02-02/lib
**FragmentPath=/etc/systemd/system/klipper.service
**Description=Klipper 3D Printer Firmware
**User=moonraker
2025-03-13 17:28:47,120 [server.py:_initialize_component()] - Performing Component Post Init: [analysis]
2025-03-13 17:28:47,120 [analysis.py:_download_klipper_estimator()] - Downloading latest klipper_estimator_linux...
2025-03-13 17:28:48,088 [eventloop.py:_wrapper()] - Error Running Callback
Traceback (most recent call last):
  File "/nix/store/d190iy452mqr61l2h3clm0n6lqqvr2x9-moonraker-0.9.3-unstable-2025-02-18/lib/moonraker/eventloop.py", line 89, in _wrapper
    await ret
  File "/nix/store/d190iy452mqr61l2h3clm0n6lqqvr2x9-moonraker-0.9.3-unstable-2025-02-18/lib/moonraker/components/http_client.py", line 514, in _process_buffer
    self.file_hdl = await self.event_loop.run_in_thread(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/lib/python3.12/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/lib/python3.12/pathlib.py", line 1013, in open
    return io.open(self, mode, buffering, encoding, errors, newline)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: '/var/lib/moonraker/tools/klipper_estimator/klipper_estimator_linux'
```
