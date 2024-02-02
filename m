From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-homewizard-energy: 4.1.1 -> 4.3.0
Date: Fri, 02 Feb 2024 03:40:25 +0000
Message-ID: <284330.c1922750107@nixpkgs.nixlore.dev>
In-Reply-To: <284330@nixpkgs.nixlore.dev>
References: <284330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284330#issuecomment-1922750107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge https://github.com/NixOS/nixpkgs/pull/284714 instead because fewer test cases of the component test fail with version 4.2.2.

pytest output
```
============================= test session starts ==============================
platform linux -- Python 3.11.7, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-0.21.1, aiohttp-1.0.5, pytest_freezer-0.4.8, mock-3.12.0, rerunfailures-13.0, socket-0.6.0, timeout-2.2.0, unordered-0.5.2, xdist-3.5.0, requests-mock-1.11.0, respx-0.20.2, anyio-4.1.0, syrupy-4.6.0
asyncio: mode=Mode.AUTO
collected 73 items                                                             

tests/components/homewizard/test_button.py ....                          [  5%]
tests/components/homewizard/test_config_flow.py .............            [ 23%]
tests/components/homewizard/test_diagnostics.py FFFFF                    [ 30%]
tests/components/homewizard/test_init.py ..........                      [ 43%]
tests/components/homewizard/test_number.py .....                         [ 50%]
tests/components/homewizard/test_sensor.py FFFFFF.F..........            [ 75%]
tests/components/homewizard/test_switch.py ..................            [100%]

=================================== FAILURES ===================================
___________________________ test_diagnostics[HWE-P1] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff1e54f40>
init_integration = <tests.common.MockConfigEntry object at 0x7ffff1e4a7a0>
snapshot = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': -4,
      'active_current_l2_a': 2,
      'act...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

    @pytest.mark.parametrize(
        "device_fixture",
        [
            "HWE-P1",
            "HWE-SKT",
            "HWE-WTR",
            "SDM230",
            "SDM630",
        ],
    )
    async def test_diagnostics(
        hass: HomeAssistant,
        hass_client: ClientSessionGenerator,
        init_integration: MockConfigEntry,
        snapshot: SnapshotAssertion,
    ) -> None:
        """Test diagnostics."""
>       assert (
            await get_diagnostics_for_config_entry(hass, hass_client, init_integration)
            == snapshot
        )
E       AssertionError: assert [+ received] == [- snapshot]
E           dict({
E             ...
E               'data': dict({
E         +       'active_ap
E         
E         ...Full output truncated (26 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff1e54f40>
init_integration = <tests.common.MockConfigEntry object at 0x7ffff1e4a7a0>
snapshot   = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': -4,
      'active_current_l2_a': 2,
      'act...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

tests/components/homewizard/test_diagnostics.py:30: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new button.homewizard entity: button.device_identify
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_dsmr_version
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_model
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_tariff
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_frequency
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_average_demand
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_gas
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:24.715 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:24.716 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:24.716 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:24.720 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:24.720 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:24.721 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:24.722 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:24.723 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:24.723 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:24.723 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:24.724 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:24.724 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:24.724 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:24.724 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:24.725 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:24.734 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:24.735 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:24.736 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:24.737 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:24.738 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-02-02 03:31:24.749 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_dsmr_version
2024-02-02 03:31:24.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_model
2024-02-02 03:31:24.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
2024-02-02 03:31:24.751 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:24.751 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_tariff
2024-02-02 03:31:24.752 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:24.752 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:24.752 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
2024-02-02 03:31:24.753 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
2024-02-02 03:31:24.753 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
2024-02-02 03:31:24.754 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
2024-02-02 03:31:24.754 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:24.755 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
2024-02-02 03:31:24.755 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
2024-02-02 03:31:24.758 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
2024-02-02 03:31:24.760 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
2024-02-02 03:31:24.763 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:24.766 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:24.770 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-02-02 03:31:24.772 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-02-02 03:31:24.777 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
2024-02-02 03:31:24.778 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
2024-02-02 03:31:24.780 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
2024-02-02 03:31:24.782 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
2024-02-02 03:31:24.784 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
2024-02-02 03:31:24.786 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
2024-02-02 03:31:24.788 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_frequency
2024-02-02 03:31:24.789 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
2024-02-02 03:31:24.791 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
2024-02-02 03:31:24.792 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
2024-02-02 03:31:24.792 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
2024-02-02 03:31:24.793 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
2024-02-02 03:31:24.793 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
2024-02-02 03:31:24.794 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_power_failures_detected
2024-02-02 03:31:24.794 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
2024-02-02 03:31:24.794 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_average_demand
2024-02-02 03:31:24.795 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
2024-02-02 03:31:24.795 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_gas
2024-02-02 03:31:24.796 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
2024-02-02 03:31:24.796 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_water_usage
2024-02-02 03:31:24.797 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
2024-02-02 03:31:24.798 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 36227)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [02/Feb/2024:03:31:24 +0000] "GET /api/diagnostics/config_entry/d6591336715132f6cf754b55faad80ef HTTP/1.1" 200 4016 "-" "Python/3.11 aiohttp/3.9.3"
WARNING:asyncio:Executing <Task finished name='Task-658' coro=<RequestHandler._handle_request() done, defined at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:442> result=(<Response OK eof>, False) created at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:527> took 0.140 seconds
------------------------------ Captured log call -------------------------------
2024-02-02 03:31:24.802 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-02-02 03:31:24.803 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-02-02 03:31:24.804 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-02-02 03:31:24.809 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-02-02 03:31:24.820 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-02-02 03:31:24.823 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-02-02 03:31:24.827 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 36227)>,)> is serving
2024-02-02 03:31:24.972 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [02/Feb/2024:03:31:24 +0000] "GET /api/diagnostics/config_entry/d6591336715132f6cf754b55faad80ef HTTP/1.1" 200 4016 "-" "Python/3.11 aiohttp/3.9.3"
2024-02-02 03:31:24.972 WARNING  MainThread asyncio:base_events.py:1917 Executing <Task finished name='Task-658' coro=<RequestHandler._handle_request() done, defined at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:442> result=(<Response OK eof>, False) created at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:527> took 0.140 seconds
__________________________ test_diagnostics[HWE-SKT] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff1e54540>
init_integration = <tests.common.MockConfigEntry object at 0x7ffff1da0f30>
snapshot = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

    @pytest.mark.parametrize(
        "device_fixture",
        [
            "HWE-P1",
            "HWE-SKT",
            "HWE-WTR",
            "SDM230",
            "SDM630",
        ],
    )
    async def test_diagnostics(
        hass: HomeAssistant,
        hass_client: ClientSessionGenerator,
        init_integration: MockConfigEntry,
        snapshot: SnapshotAssertion,
    ) -> None:
        """Test diagnostics."""
>       assert (
            await get_diagnostics_for_config_entry(hass, hass_client, init_integration)
            == snapshot
        )
E       AssertionError: assert [+ received] == [- snapshot]
E           dict({
E             ...
E               'data': dict({
E         +       'active_ap
E         
E         ...Full output truncated (26 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff1e54540>
init_integration = <tests.common.MockConfigEntry object at 0x7ffff1da0f30>
snapshot   = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

tests/components/homewizard/test_diagnostics.py:30: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new button.homewizard entity: button.device_identify
INFO:homeassistant.helpers.entity_registry:Registered new number.homewizard entity: number.device_status_light_brightness
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_switch_lock
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:25.044 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:25.045 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:25.045 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:25.050 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:25.050 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:25.051 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:25.052 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:25.052 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:25.053 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:25.054 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:25.054 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:25.054 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:25.055 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:25.055 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:25.055 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:25.065 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:25.065 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:25.066 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:25.068 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:25.070 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-02-02 03:31:25.072 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new number.homewizard entity: number.device_status_light_brightness
2024-02-02 03:31:25.074 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:25.075 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:25.075 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:25.075 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:25.076 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:25.076 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:25.077 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device
2024-02-02 03:31:25.078 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_switch_lock
2024-02-02 03:31:25.078 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 36599)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/bcab417676aa9ac46ae125f41686554e HTTP/1.1" 200 4017 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-02-02 03:31:25.082 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-02-02 03:31:25.083 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-02-02 03:31:25.084 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-02-02 03:31:25.086 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-02-02 03:31:25.087 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-02-02 03:31:25.090 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-02-02 03:31:25.092 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 36599)>,)> is serving
2024-02-02 03:31:25.098 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/bcab417676aa9ac46ae125f41686554e HTTP/1.1" 200 4017 "-" "Python/3.11 aiohttp/3.9.3"
__________________________ test_diagnostics[HWE-WTR] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe3998cc0>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe3916250>
snapshot = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

    @pytest.mark.parametrize(
        "device_fixture",
        [
            "HWE-P1",
            "HWE-SKT",
            "HWE-WTR",
            "SDM230",
            "SDM630",
        ],
    )
    async def test_diagnostics(
        hass: HomeAssistant,
        hass_client: ClientSessionGenerator,
        init_integration: MockConfigEntry,
        snapshot: SnapshotAssertion,
    ) -> None:
        """Test diagnostics."""
>       assert (
            await get_diagnostics_for_config_entry(hass, hass_client, init_integration)
            == snapshot
        )
E       AssertionError: assert [+ received] == [- snapshot]
E           dict({
E             ...
E               'data': dict({
E         +       'active_ap
E         
E         ...Full output truncated (26 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe3998cc0>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe3916250>
snapshot   = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

tests/components/homewizard/test_diagnostics.py:30: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:25.163 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:25.163 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:25.163 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:25.167 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:25.168 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:25.168 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:25.169 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:25.170 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:25.170 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:25.171 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:25.171 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:25.171 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:25.172 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:25.172 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:25.172 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:25.182 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:25.182 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:25.183 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:25.184 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:25.187 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:25.188 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:25.188 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_water_usage
2024-02-02 03:31:25.188 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 34293)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/4dc8cf14a0075230e17eb1d5b60979eb HTTP/1.1" 200 3885 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-02-02 03:31:25.191 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-02-02 03:31:25.192 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-02-02 03:31:25.193 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-02-02 03:31:25.195 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-02-02 03:31:25.196 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-02-02 03:31:25.199 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-02-02 03:31:25.201 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 34293)>,)> is serving
2024-02-02 03:31:25.207 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/4dc8cf14a0075230e17eb1d5b60979eb HTTP/1.1" 200 3885 "-" "Python/3.11 aiohttp/3.9.3"
___________________________ test_diagnostics[SDM230] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe3816160>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe39f8f30>
snapshot = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

    @pytest.mark.parametrize(
        "device_fixture",
        [
            "HWE-P1",
            "HWE-SKT",
            "HWE-WTR",
            "SDM230",
            "SDM630",
        ],
    )
    async def test_diagnostics(
        hass: HomeAssistant,
        hass_client: ClientSessionGenerator,
        init_integration: MockConfigEntry,
        snapshot: SnapshotAssertion,
    ) -> None:
        """Test diagnostics."""
>       assert (
            await get_diagnostics_for_config_entry(hass, hass_client, init_integration)
            == snapshot
        )
E       AssertionError: assert [+ received] == [- snapshot]
E           dict({
E             ...
E               'data': dict({
E         +       'active_ap
E         
E         ...Full output truncated (26 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe3816160>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe39f8f30>
snapshot   = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

tests/components/homewizard/test_diagnostics.py:30: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:25.268 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:25.269 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:25.269 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:25.273 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:25.274 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:25.274 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:25.275 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:25.276 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:25.276 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:25.276 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:25.277 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:25.277 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:25.277 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:25.278 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:25.278 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:25.287 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:25.288 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:25.289 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:25.289 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:25.293 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:25.294 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:25.294 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:25.295 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:25.295 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:25.296 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:25.297 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 43949)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/57e31f03a57730e0ec1ce3008ade8d1d HTTP/1.1" 200 3942 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-02-02 03:31:25.300 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-02-02 03:31:25.301 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-02-02 03:31:25.302 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-02-02 03:31:25.304 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-02-02 03:31:25.305 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-02-02 03:31:25.308 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-02-02 03:31:25.310 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 43949)>,)> is serving
2024-02-02 03:31:25.316 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/57e31f03a57730e0ec1ce3008ade8d1d HTTP/1.1" 200 3942 "-" "Python/3.11 aiohttp/3.9.3"
___________________________ test_diagnostics[SDM630] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe389b240>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe39fb240>
snapshot = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

    @pytest.mark.parametrize(
        "device_fixture",
        [
            "HWE-P1",
            "HWE-SKT",
            "HWE-WTR",
            "SDM230",
            "SDM630",
        ],
    )
    async def test_diagnostics(
        hass: HomeAssistant,
        hass_client: ClientSessionGenerator,
        init_integration: MockConfigEntry,
        snapshot: SnapshotAssertion,
    ) -> None:
        """Test diagnostics."""
>       assert (
            await get_diagnostics_for_config_entry(hass, hass_client, init_integration)
            == snapshot
        )
E       AssertionError: assert [+ received] == [- snapshot]
E           dict({
E             ...
E               'data': dict({
E         +       'active_ap
E         
E         ...Full output truncated (26 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe389b240>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe39fb240>
snapshot   = dict({
  'data': dict({
    'data': dict({
      'active_current_l1_a': None,
      'active_current_l2_a': None,
     ...CTED**',
    'product_name': 'Product name',
    'product_type': 'product_type',
    'serial': '**REDACTED**',
  }),
})

tests/components/homewizard/test_diagnostics.py:30: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:25.378 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:25.378 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:25.378 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:25.382 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:25.383 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:25.384 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:25.384 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:25.385 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:25.385 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:25.386 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:25.386 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:25.386 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:25.387 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:25.387 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:25.387 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:25.397 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:25.398 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:25.398 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:25.399 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:25.403 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:25.404 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:25.404 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:25.405 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:25.405 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:25.406 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:25.406 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-02-02 03:31:25.407 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-02-02 03:31:25.408 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 46677)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/6fd8c4452bc0199b11ae04f2d69141a8 HTTP/1.1" 200 3947 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-02-02 03:31:25.412 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-02-02 03:31:25.413 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-02-02 03:31:25.414 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-02-02 03:31:25.417 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-02-02 03:31:25.418 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-02-02 03:31:25.420 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-02-02 03:31:25.423 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 46677)>,)> is serving
2024-02-02 03:31:25.428 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [02/Feb/2024:03:31:25 +0000] "GET /api/diagnostics/config_entry/6fd8c4452bc0199b11ae04f2d69141a8 HTTP/1.1" 200 3947 "-" "Python/3.11 aiohttp/3.9.3"
_______________________ test_sensors[HWE-P1-entity_ids0] _______________________

hass = <HomeAssistant RUNNING>
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe39ddbd0>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7ffff0ba6110>
snapshot = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '4.19',
  'via_device_id': None,
})
entity_ids = ['sensor.device_dsmr_version', 'sensor.device_smart_meter_model', 'sensor.device_smart_meter_identifier', 'sensor.device_wi_fi_ssid', 'sensor.device_active_tariff', 'sensor.device_wi_fi_strength', ...]

    @pytest.mark.usefixtures("entity_registry_enabled_by_default")
    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_dsmr_version",
                    "sensor.device_smart_meter_model",
                    "sensor.device_smart_meter_identifier",
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_active_tariff",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_gas_meter_identifier",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-P1-zero-values",
                [
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                ],
            ),
        ],
    )
    async def test_sensors(
        hass: HomeAssistant,
        device_registry: dr.DeviceRegistry,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        entity_ids: list[str],
    ) -> None:
        """Test that sensor entity snapshots match."""
        for entity_id in entity_ids:
>           assert (state := hass.states.get(entity_id))
E           assert None

device_entry = DeviceEntry(area_id=None, config_entries={'6564282274c61d608297836bc37af2fe'}, configuration_url=None, connections={('...user=None, name='Device', serial_number=None, suggested_area=None, sw_version='4.19', via_device_id=None, is_new=False)
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe39ddbd0>
entity_entry = RegistryEntry(entity_id='sensor.device_wi_fi_ssid', unique_id='aabbccddeeff_wifi_ssid', platform='homewizard', previou...on='mdi:wifi', original_name='Wi-Fi SSID', supported_features=0, translation_key='wifi_ssid', unit_of_measurement=None)
entity_id  = 'sensor.device_active_tariff'
entity_ids = ['sensor.device_dsmr_version', 'sensor.device_smart_meter_model', 'sensor.device_smart_meter_identifier', 'sensor.device_wi_fi_ssid', 'sensor.device_active_tariff', 'sensor.device_wi_fi_strength', ...]
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7ffff0ba6110>
hass       = <HomeAssistant RUNNING>
snapshot   = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '4.19',
  'via_device_id': None,
})
state      = None

tests/components/homewizard/test_sensor.py:166: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new button.homewizard entity: button.device_identify
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_dsmr_version
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_model
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_tariff
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_frequency
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_average_demand
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_gas
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:26.819 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:26.820 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:26.820 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:26.824 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:26.825 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:26.826 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:26.826 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:26.827 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:26.827 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:26.828 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:26.828 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:26.828 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:26.829 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:26.829 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:26.829 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:26.839 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:26.840 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:26.841 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:26.842 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:26.843 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-02-02 03:31:26.855 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_dsmr_version
2024-02-02 03:31:26.855 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_model
2024-02-02 03:31:26.856 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
2024-02-02 03:31:26.856 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:26.857 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_tariff
2024-02-02 03:31:26.857 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:26.857 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:26.858 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
2024-02-02 03:31:26.858 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
2024-02-02 03:31:26.859 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
2024-02-02 03:31:26.859 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
2024-02-02 03:31:26.860 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:26.860 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
2024-02-02 03:31:26.861 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
2024-02-02 03:31:26.861 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
2024-02-02 03:31:26.862 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
2024-02-02 03:31:26.862 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:26.863 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:26.864 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-02-02 03:31:26.864 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-02-02 03:31:26.865 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
2024-02-02 03:31:26.865 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
2024-02-02 03:31:26.866 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
2024-02-02 03:31:26.866 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
2024-02-02 03:31:26.867 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
2024-02-02 03:31:26.867 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
2024-02-02 03:31:26.868 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_frequency
2024-02-02 03:31:26.868 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
2024-02-02 03:31:26.869 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
2024-02-02 03:31:26.869 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
2024-02-02 03:31:26.870 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
2024-02-02 03:31:26.870 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
2024-02-02 03:31:26.871 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
2024-02-02 03:31:26.871 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_power_failures_detected
2024-02-02 03:31:26.872 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
2024-02-02 03:31:26.872 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_average_demand
2024-02-02 03:31:26.873 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
2024-02-02 03:31:26.873 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_gas
2024-02-02 03:31:26.874 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
2024-02-02 03:31:26.874 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_water_usage
2024-02-02 03:31:26.875 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
2024-02-02 03:31:26.875 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
_________________ test_sensors[HWE-P1-zero-values-entity_ids1] _________________

hass = <HomeAssistant RUNNING>
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7ffff2f00dd0>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe3a25190>
snapshot = SnapshotAssertion(name='snapshot', num_executions=0)
entity_ids = ['sensor.device_total_energy_import', 'sensor.device_total_energy_import_tariff_1', 'sensor.device_total_energy_import..._total_energy_import_tariff_3', 'sensor.device_total_energy_import_tariff_4', 'sensor.device_total_energy_export', ...]

    @pytest.mark.usefixtures("entity_registry_enabled_by_default")
    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_dsmr_version",
                    "sensor.device_smart_meter_model",
                    "sensor.device_smart_meter_identifier",
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_active_tariff",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_gas_meter_identifier",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-P1-zero-values",
                [
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                ],
            ),
        ],
    )
    async def test_sensors(
        hass: HomeAssistant,
        device_registry: dr.DeviceRegistry,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        entity_ids: list[str],
    ) -> None:
        """Test that sensor entity snapshots match."""
        for entity_id in entity_ids:
>           assert (state := hass.states.get(entity_id))
E           assert None

device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7ffff2f00dd0>
entity_id  = 'sensor.device_total_energy_import'
entity_ids = ['sensor.device_total_energy_import', 'sensor.device_total_energy_import_tariff_1', 'sensor.device_total_energy_import..._total_energy_import_tariff_3', 'sensor.device_total_energy_import_tariff_4', 'sensor.device_total_energy_export', ...]
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe3a25190>
hass       = <HomeAssistant RUNNING>
snapshot   = SnapshotAssertion(name='snapshot', num_executions=0)
state      = None

tests/components/homewizard/test_sensor.py:166: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new button.homewizard entity: button.device_identify
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_dsmr_version
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_model
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_tariff
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_frequency
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_average_demand
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_gas
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:26.948 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:26.948 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:26.949 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:26.953 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:26.953 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:26.954 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:26.954 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:26.955 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:26.956 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:26.956 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:26.956 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:26.957 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:26.957 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:26.957 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:26.958 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:26.967 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:26.968 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:26.970 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:26.971 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:26.972 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-02-02 03:31:26.983 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_dsmr_version
2024-02-02 03:31:26.983 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_model
2024-02-02 03:31:26.984 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
2024-02-02 03:31:26.984 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:26.984 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_tariff
2024-02-02 03:31:26.985 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:26.985 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:26.986 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
2024-02-02 03:31:26.986 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
2024-02-02 03:31:26.987 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
2024-02-02 03:31:26.987 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
2024-02-02 03:31:26.988 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:26.988 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
2024-02-02 03:31:26.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
2024-02-02 03:31:26.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
2024-02-02 03:31:26.990 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
2024-02-02 03:31:26.990 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:26.991 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:26.991 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-02-02 03:31:26.992 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-02-02 03:31:26.993 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
2024-02-02 03:31:26.993 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
2024-02-02 03:31:26.994 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
2024-02-02 03:31:26.994 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
2024-02-02 03:31:26.995 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
2024-02-02 03:31:26.995 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
2024-02-02 03:31:26.996 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_frequency
2024-02-02 03:31:26.996 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
2024-02-02 03:31:26.997 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
2024-02-02 03:31:26.997 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
2024-02-02 03:31:26.997 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
2024-02-02 03:31:26.998 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
2024-02-02 03:31:26.998 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
2024-02-02 03:31:26.999 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_power_failures_detected
2024-02-02 03:31:26.999 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
2024-02-02 03:31:27.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_average_demand
2024-02-02 03:31:27.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
2024-02-02 03:31:27.001 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_gas
2024-02-02 03:31:27.001 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
2024-02-02 03:31:27.002 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_water_usage
2024-02-02 03:31:27.002 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
2024-02-02 03:31:27.003 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
______________________ test_sensors[HWE-SKT-entity_ids2] _______________________

hass = <HomeAssistant RUNNING>
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe2e48b50>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe37cdcd0>
snapshot = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '3.03',
  'via_device_id': None,
})
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_total_energy_import', 'sensor.device_total_energy_export', 'sensor.device_active_power', 'sensor.device_active_power_phase_1']

    @pytest.mark.usefixtures("entity_registry_enabled_by_default")
    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_dsmr_version",
                    "sensor.device_smart_meter_model",
                    "sensor.device_smart_meter_identifier",
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_active_tariff",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_gas_meter_identifier",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-P1-zero-values",
                [
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                ],
            ),
        ],
    )
    async def test_sensors(
        hass: HomeAssistant,
        device_registry: dr.DeviceRegistry,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        entity_ids: list[str],
    ) -> None:
        """Test that sensor entity snapshots match."""
        for entity_id in entity_ids:
>           assert (state := hass.states.get(entity_id))
E           assert None

device_entry = DeviceEntry(area_id=None, config_entries={'c24cbef1867df40ec2df6c2ede588b10'}, configuration_url=None, connections={('...user=None, name='Device', serial_number=None, suggested_area=None, sw_version='3.03', via_device_id=None, is_new=False)
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe2e48b50>
entity_entry = RegistryEntry(entity_id='sensor.device_wi_fi_strength', unique_id='aabbccddeeff_wifi_strength', platform='homewizard',...:wifi', original_name='Wi-Fi strength', supported_features=0, translation_key='wifi_strength', unit_of_measurement='%')
entity_id  = 'sensor.device_total_energy_import'
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_total_energy_import', 'sensor.device_total_energy_export', 'sensor.device_active_power', 'sensor.device_active_power_phase_1']
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe37cdcd0>
hass       = <HomeAssistant RUNNING>
snapshot   = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '3.03',
  'via_device_id': None,
})
state      = None

tests/components/homewizard/test_sensor.py:166: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new button.homewizard entity: button.device_identify
INFO:homeassistant.helpers.entity_registry:Registered new number.homewizard entity: number.device_status_light_brightness
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_switch_lock
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:27.066 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:27.067 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:27.067 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:27.071 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:27.072 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:27.073 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:27.073 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:27.074 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:27.074 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:27.075 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:27.075 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:27.075 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:27.076 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:27.076 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:27.076 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:27.086 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:27.087 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:27.089 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:27.090 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:27.092 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-02-02 03:31:27.095 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new number.homewizard entity: number.device_status_light_brightness
2024-02-02 03:31:27.097 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:27.097 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:27.097 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:27.098 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:27.098 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:27.099 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:27.100 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device
2024-02-02 03:31:27.101 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_switch_lock
2024-02-02 03:31:27.101 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
______________________ test_sensors[HWE-WTR-entity_ids3] _______________________

hass = <HomeAssistant RUNNING>
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe38ff290>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe38fe210>
snapshot = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '2.03',
  'via_device_id': None,
})
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_active_water_usage', 'sensor.device_total_water_usage']

    @pytest.mark.usefixtures("entity_registry_enabled_by_default")
    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_dsmr_version",
                    "sensor.device_smart_meter_model",
                    "sensor.device_smart_meter_identifier",
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_active_tariff",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_gas_meter_identifier",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-P1-zero-values",
                [
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                ],
            ),
        ],
    )
    async def test_sensors(
        hass: HomeAssistant,
        device_registry: dr.DeviceRegistry,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        entity_ids: list[str],
    ) -> None:
        """Test that sensor entity snapshots match."""
        for entity_id in entity_ids:
>           assert (state := hass.states.get(entity_id))
E           assert None

device_entry = DeviceEntry(area_id=None, config_entries={'bd0b37960666da5282fddaaf3f414196'}, configuration_url=None, connections={('...user=None, name='Device', serial_number=None, suggested_area=None, sw_version='2.03', via_device_id=None, is_new=False)
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe38ff290>
entity_entry = RegistryEntry(entity_id='sensor.device_wi_fi_strength', unique_id='aabbccddeeff_wifi_strength', platform='homewizard',...:wifi', original_name='Wi-Fi strength', supported_features=0, translation_key='wifi_strength', unit_of_measurement='%')
entity_id  = 'sensor.device_active_water_usage'
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_active_water_usage', 'sensor.device_total_water_usage']
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe38fe210>
hass       = <HomeAssistant RUNNING>
snapshot   = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '2.03',
  'via_device_id': None,
})
state      = None

tests/components/homewizard/test_sensor.py:166: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:27.158 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:27.159 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:27.159 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:27.163 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:27.164 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:27.165 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:27.165 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:27.166 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:27.167 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:27.167 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:27.168 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:27.168 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:27.168 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:27.169 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:27.169 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:27.179 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:27.180 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:27.181 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:27.182 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:27.185 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:27.186 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:27.187 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_water_usage
2024-02-02 03:31:27.187 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
_______________________ test_sensors[SDM230-entity_ids4] _______________________

hass = <HomeAssistant RUNNING>
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe3896150>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe3894750>
snapshot = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '3.06',
  'via_device_id': None,
})
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_total_energy_import', 'sensor.device_total_energy_export', 'sensor.device_active_power', 'sensor.device_active_power_phase_1']

    @pytest.mark.usefixtures("entity_registry_enabled_by_default")
    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_dsmr_version",
                    "sensor.device_smart_meter_model",
                    "sensor.device_smart_meter_identifier",
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_active_tariff",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_gas_meter_identifier",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-P1-zero-values",
                [
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                ],
            ),
        ],
    )
    async def test_sensors(
        hass: HomeAssistant,
        device_registry: dr.DeviceRegistry,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        entity_ids: list[str],
    ) -> None:
        """Test that sensor entity snapshots match."""
        for entity_id in entity_ids:
>           assert (state := hass.states.get(entity_id))
E           assert None

device_entry = DeviceEntry(area_id=None, config_entries={'a950e2f2b8f03dab2ef0cb3b54f6d8a0'}, configuration_url=None, connections={('...user=None, name='Device', serial_number=None, suggested_area=None, sw_version='3.06', via_device_id=None, is_new=False)
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe3896150>
entity_entry = RegistryEntry(entity_id='sensor.device_wi_fi_strength', unique_id='aabbccddeeff_wifi_strength', platform='homewizard',...:wifi', original_name='Wi-Fi strength', supported_features=0, translation_key='wifi_strength', unit_of_measurement='%')
entity_id  = 'sensor.device_total_energy_import'
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_total_energy_import', 'sensor.device_total_energy_export', 'sensor.device_active_power', 'sensor.device_active_power_phase_1']
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe3894750>
hass       = <HomeAssistant RUNNING>
snapshot   = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '3.06',
  'via_device_id': None,
})
state      = None

tests/components/homewizard/test_sensor.py:166: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:27.242 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:27.243 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:27.243 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:27.247 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:27.248 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:27.249 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:27.249 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:27.250 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:27.250 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:27.251 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:27.251 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:27.251 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:27.251 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:27.252 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:27.252 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:27.262 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:27.262 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:27.263 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:27.264 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:27.268 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:27.269 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:27.269 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:27.269 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:27.270 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:27.271 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:27.271 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
_______________________ test_sensors[SDM630-entity_ids5] _______________________

hass = <HomeAssistant RUNNING>
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe3867a50>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe382bed0>
snapshot = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '3.06',
  'via_device_id': None,
})
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_total_energy_import', 'sensor.device_total_energy_export', 'sensor.device_active_power', 'sensor.device_active_power_phase_1', ...]

    @pytest.mark.usefixtures("entity_registry_enabled_by_default")
    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_dsmr_version",
                    "sensor.device_smart_meter_model",
                    "sensor.device_smart_meter_identifier",
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_active_tariff",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_gas_meter_identifier",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-P1-zero-values",
                [
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_import_tariff_1",
                    "sensor.device_total_energy_import_tariff_2",
                    "sensor.device_total_energy_import_tariff_3",
                    "sensor.device_total_energy_import_tariff_4",
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                    "sensor.device_voltage_sags_detected_phase_1",
                    "sensor.device_voltage_sags_detected_phase_2",
                    "sensor.device_voltage_sags_detected_phase_3",
                    "sensor.device_voltage_swells_detected_phase_1",
                    "sensor.device_voltage_swells_detected_phase_2",
                    "sensor.device_voltage_swells_detected_phase_3",
                    "sensor.device_power_failures_detected",
                    "sensor.device_long_power_failures_detected",
                    "sensor.device_active_average_demand",
                    "sensor.device_peak_demand_current_month",
                    "sensor.device_total_gas",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_water_usage",
                    "sensor.device_total_water_usage",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_ssid",
                    "sensor.device_wi_fi_strength",
                    "sensor.device_total_energy_import",
                    "sensor.device_total_energy_export",
                    "sensor.device_active_power",
                    "sensor.device_active_power_phase_1",
                    "sensor.device_active_power_phase_2",
                    "sensor.device_active_power_phase_3",
                ],
            ),
        ],
    )
    async def test_sensors(
        hass: HomeAssistant,
        device_registry: dr.DeviceRegistry,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        entity_ids: list[str],
    ) -> None:
        """Test that sensor entity snapshots match."""
        for entity_id in entity_ids:
>           assert (state := hass.states.get(entity_id))
E           assert None

device_entry = DeviceEntry(area_id=None, config_entries={'a784c0ef49506cb1eb8da5052d0a27c8'}, configuration_url=None, connections={('...user=None, name='Device', serial_number=None, suggested_area=None, sw_version='3.06', via_device_id=None, is_new=False)
device_registry = <homeassistant.helpers.device_registry.DeviceRegistry object at 0x7fffe3867a50>
entity_entry = RegistryEntry(entity_id='sensor.device_wi_fi_strength', unique_id='aabbccddeeff_wifi_strength', platform='homewizard',...:wifi', original_name='Wi-Fi strength', supported_features=0, translation_key='wifi_strength', unit_of_measurement='%')
entity_id  = 'sensor.device_total_energy_import'
entity_ids = ['sensor.device_wi_fi_ssid', 'sensor.device_wi_fi_strength', 'sensor.device_total_energy_import', 'sensor.device_total_energy_export', 'sensor.device_active_power', 'sensor.device_active_power_phase_1', ...]
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe382bed0>
hass       = <HomeAssistant RUNNING>
snapshot   = DeviceRegistryEntrySnapshot({
  'area_id': None,
  'config_entries': <ANY>,
  'configuration_url': None,
  'connection..._by_user': None,
  'serial_number': None,
  'suggested_area': None,
  'sw_version': '3.06',
  'via_device_id': None,
})
state      = None

tests/components/homewizard/test_sensor.py:166: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:27.324 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:27.325 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:27.325 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:27.329 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:27.329 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:27.330 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:27.331 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:27.332 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:27.332 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:27.332 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:27.333 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:27.333 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:27.333 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:27.334 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:27.334 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:27.343 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:27.344 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:27.345 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:27.345 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:27.350 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:27.350 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:27.351 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:27.351 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:27.352 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:27.353 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:27.353 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-02-02 03:31:27.354 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-02-02 03:31:27.355 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
_____ test_disabled_by_default_sensors[HWE-P1-unused-exports-entity_ids1] ______

hass = <HomeAssistant RUNNING>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe2d2a410>
entity_ids = ['sensor.device_total_energy_export', 'sensor.device_total_energy_export_tariff_1', 'sensor.device_total_energy_export_tariff_2', 'sensor.device_total_energy_export_tariff_3', 'sensor.device_total_energy_export_tariff_4']

    @pytest.mark.parametrize(
        ("device_fixture", "entity_ids"),
        [
            (
                "HWE-P1",
                [
                    "sensor.device_wi_fi_strength",
                    "sensor.device_active_voltage_phase_1",
                    "sensor.device_active_voltage_phase_2",
                    "sensor.device_active_voltage_phase_3",
                    "sensor.device_active_current_phase_1",
                    "sensor.device_active_current_phase_2",
                    "sensor.device_active_current_phase_3",
                    "sensor.device_active_frequency",
                ],
            ),
            (
                "HWE-P1-unused-exports",
                [
                    "sensor.device_total_energy_export",
                    "sensor.device_total_energy_export_tariff_1",
                    "sensor.device_total_energy_export_tariff_2",
                    "sensor.device_total_energy_export_tariff_3",
                    "sensor.device_total_energy_export_tariff_4",
                ],
            ),
            (
                "HWE-SKT",
                [
                    "sensor.device_wi_fi_strength",
                ],
            ),
            (
                "HWE-WTR",
                [
                    "sensor.device_wi_fi_strength",
                ],
            ),
            (
                "SDM230",
                [
                    "sensor.device_wi_fi_strength",
                ],
            ),
            (
                "SDM630",
                [
                    "sensor.device_wi_fi_strength",
                ],
            ),
        ],
    )
    async def test_disabled_by_default_sensors(
        hass: HomeAssistant, entity_registry: er.EntityRegistry, entity_ids: list[str]
    ) -> None:
        """Test the disabled by default sensors."""
        for entity_id in entity_ids:
            assert not hass.states.get(entity_id)
    
>           assert (entry := entity_registry.async_get(entity_id))
E           assert None

entity_id  = 'sensor.device_total_energy_export'
entity_ids = ['sensor.device_total_energy_export', 'sensor.device_total_energy_export_tariff_1', 'sensor.device_total_energy_export_tariff_2', 'sensor.device_total_energy_export_tariff_3', 'sensor.device_total_energy_export_tariff_4']
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe2d2a410>
entry      = None
hass       = <HomeAssistant RUNNING>

tests/components/homewizard/test_sensor.py:236: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homewizard from homeassistant.components.homewizard
INFO:homeassistant.setup:Setting up homewizard
INFO:homeassistant.setup:Setup of domain homewizard took 0.0 seconds
INFO:homeassistant.loader:Loaded button from homeassistant.components.button
INFO:homeassistant.loader:Loaded number from homeassistant.components.number
INFO:homeassistant.loader:Loaded sensor from homeassistant.components.sensor
INFO:homeassistant.loader:Loaded switch from homeassistant.components.switch
INFO:homeassistant.setup:Setting up button
INFO:homeassistant.setup:Setup of domain button took 0.0 seconds
INFO:homeassistant.setup:Setting up number
INFO:homeassistant.setup:Setup of domain number took 0.0 seconds
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.setup:Setting up switch
INFO:homeassistant.setup:Setup of domain switch took 0.0 seconds
INFO:homeassistant.components.button:Setting up homewizard.button
INFO:homeassistant.components.number:Setting up homewizard.number
INFO:homeassistant.components.sensor:Setting up homewizard.sensor
INFO:homeassistant.components.switch:Setting up homewizard.switch
INFO:homeassistant.helpers.entity_registry:Registered new button.homewizard entity: button.device_identify
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_dsmr_version
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_model
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_tariff
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_frequency
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_average_demand
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_gas
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-02-02 03:31:27.569 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-02-02 03:31:27.570 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-02-02 03:31:27.570 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-02-02 03:31:27.574 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-02-02 03:31:27.574 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-02-02 03:31:27.575 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-02-02 03:31:27.576 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-02-02 03:31:27.577 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-02-02 03:31:27.577 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-02-02 03:31:27.577 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-02-02 03:31:27.578 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-02-02 03:31:27.578 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-02-02 03:31:27.578 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-02-02 03:31:27.578 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-02-02 03:31:27.579 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-02-02 03:31:27.589 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-02-02 03:31:27.589 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-02-02 03:31:27.590 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-02-02 03:31:27.592 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-02-02 03:31:27.593 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-02-02 03:31:27.603 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_dsmr_version
2024-02-02 03:31:27.604 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_model
2024-02-02 03:31:27.604 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
2024-02-02 03:31:27.605 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-02-02 03:31:27.605 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_tariff
2024-02-02 03:31:27.605 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-02-02 03:31:27.606 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_import
2024-02-02 03:31:27.606 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
2024-02-02 03:31:27.607 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
2024-02-02 03:31:27.608 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
2024-02-02 03:31:27.608 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
2024-02-02 03:31:27.609 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_energy_export
2024-02-02 03:31:27.609 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
2024-02-02 03:31:27.609 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
2024-02-02 03:31:27.610 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
2024-02-02 03:31:27.610 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
2024-02-02 03:31:27.610 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-02-02 03:31:27.611 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-02-02 03:31:27.612 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-02-02 03:31:27.612 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-02-02 03:31:27.613 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
2024-02-02 03:31:27.613 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
2024-02-02 03:31:27.613 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
2024-02-02 03:31:27.614 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
2024-02-02 03:31:27.614 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
2024-02-02 03:31:27.614 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
2024-02-02 03:31:27.615 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_frequency
2024-02-02 03:31:27.615 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
2024-02-02 03:31:27.616 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
2024-02-02 03:31:27.616 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
2024-02-02 03:31:27.616 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
2024-02-02 03:31:27.617 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
2024-02-02 03:31:27.617 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
2024-02-02 03:31:27.618 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_power_failures_detected
2024-02-02 03:31:27.618 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
2024-02-02 03:31:27.619 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_average_demand
2024-02-02 03:31:27.619 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
2024-02-02 03:31:27.619 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_gas
2024-02-02 03:31:27.620 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
2024-02-02 03:31:27.620 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_water_usage
2024-02-02 03:31:27.621 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
2024-02-02 03:31:27.622 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
=============================== warnings summary ===============================
tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-P1]
  /nix/store/2vip3cppaxyjyrymphhwm3p5iq1iacgm-python3.11-acme-2.7.4/lib/python3.11/site-packages/acme/crypto_util.py:372: DeprecationWarning: X509Extension support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
    extensions: Optional[List[crypto.X509Extension]] = None,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
5 snapshots failed. 61 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-P1] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-SKT] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-WTR] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[SDM230] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[SDM630] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-P1-entity_ids0] - assert None
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-P1-zero-values-entity_ids1] - assert None
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-SKT-entity_ids2] - assert None
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-WTR-entity_ids3] - assert None
FAILED tests/components/homewizard/test_sensor.py::test_sensors[SDM230-entity_ids4] - assert None
FAILED tests/components/homewizard/test_sensor.py::test_sensors[SDM630-entity_ids5] - assert None
FAILED tests/components/homewizard/test_sensor.py::test_disabled_by_default_sensors[HWE-P1-unused-exports-entity_ids1] - assert None
=================== 12 failed, 61 passed, 1 warning in 7.19s ===================
```
