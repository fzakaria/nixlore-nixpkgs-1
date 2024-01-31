From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-homewizard-energy: 4.1.1 -> 4.2.2
Date: Wed, 31 Jan 2024 00:04:38 +0000
Message-ID: <284714.c1918119991@nixpkgs.nixlore.dev>
In-Reply-To: <284714@nixpkgs.nixlore.dev>
References: <284714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284714#issuecomment-1918119991
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `home-assistant.tests.components.homewizard` will probably fail until [home-assistant/core#108738](https://github.com/home-assistant/core/pull/108738) lands in our version of home-assistant

Actually the test also fails on HA 2024.1.6.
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
tests/components/homewizard/test_sensor.py ..................            [ 75%]
tests/components/homewizard/test_switch.py ..................            [100%]

=================================== FAILURES ===================================
___________________________ test_diagnostics[HWE-P1] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff0330e00>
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
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff0330e00>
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
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_tariff
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export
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
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_average_demand
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_gas
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-01-31 00:01:26.612 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-01-31 00:01:26.613 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-01-31 00:01:26.613 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-01-31 00:01:26.617 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-01-31 00:01:26.618 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-01-31 00:01:26.619 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-01-31 00:01:26.619 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-01-31 00:01:26.620 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-01-31 00:01:26.620 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-01-31 00:01:26.621 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-01-31 00:01:26.621 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-01-31 00:01:26.621 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-01-31 00:01:26.622 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-01-31 00:01:26.622 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-01-31 00:01:26.623 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-01-31 00:01:26.632 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-01-31 00:01:26.633 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-01-31 00:01:26.634 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-01-31 00:01:26.635 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-01-31 00:01:26.636 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-01-31 00:01:26.647 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_dsmr_version
2024-01-31 00:01:26.648 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_model
2024-01-31 00:01:26.648 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_smart_meter_identifier
2024-01-31 00:01:26.649 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-01-31 00:01:26.649 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_tariff
2024-01-31 00:01:26.649 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-01-31 00:01:26.650 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import
2024-01-31 00:01:26.650 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_1
2024-01-31 00:01:26.651 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_2
2024-01-31 00:01:26.651 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_3
2024-01-31 00:01:26.652 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import_tariff_4
2024-01-31 00:01:26.652 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export
2024-01-31 00:01:26.653 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_1
2024-01-31 00:01:26.653 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_2
2024-01-31 00:01:26.653 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_3
2024-01-31 00:01:26.654 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export_tariff_4
2024-01-31 00:01:26.654 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-01-31 00:01:26.655 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-01-31 00:01:26.656 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-01-31 00:01:26.656 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-01-31 00:01:26.657 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_1
2024-01-31 00:01:26.657 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_2
2024-01-31 00:01:26.658 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_voltage_phase_3
2024-01-31 00:01:26.658 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_1
2024-01-31 00:01:26.658 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_2
2024-01-31 00:01:26.659 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_current_phase_3
2024-01-31 00:01:26.659 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_frequency
2024-01-31 00:01:26.659 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_1
2024-01-31 00:01:26.660 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_2
2024-01-31 00:01:26.660 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_sags_detected_phase_3
2024-01-31 00:01:26.660 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_1
2024-01-31 00:01:26.661 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_2
2024-01-31 00:01:26.661 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_voltage_swells_detected_phase_3
2024-01-31 00:01:26.662 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_power_failures_detected
2024-01-31 00:01:26.662 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_long_power_failures_detected
2024-01-31 00:01:26.663 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_average_demand
2024-01-31 00:01:26.663 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_peak_demand_current_month
2024-01-31 00:01:26.664 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_gas
2024-01-31 00:01:26.664 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_gas_meter_identifier
2024-01-31 00:01:26.665 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_water_usage
2024-01-31 00:01:26.665 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
2024-01-31 00:01:26.666 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 42597)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [31/Jan/2024:00:01:26 +0000] "GET /api/diagnostics/config_entry/37d1df52aeddd01200603117851940a7 HTTP/1.1" 200 4016 "-" "Python/3.11 aiohttp/3.9.3"
WARNING:asyncio:Executing <Task finished name='Task-658' coro=<RequestHandler._handle_request() done, defined at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:442> result=(<Response OK eof>, False) created at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:527> took 0.144 seconds
------------------------------ Captured log call -------------------------------
2024-01-31 00:01:26.671 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-01-31 00:01:26.672 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-01-31 00:01:26.673 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-01-31 00:01:26.678 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-01-31 00:01:26.689 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-01-31 00:01:26.693 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-01-31 00:01:26.696 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 42597)>,)> is serving
2024-01-31 00:01:26.845 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [31/Jan/2024:00:01:26 +0000] "GET /api/diagnostics/config_entry/37d1df52aeddd01200603117851940a7 HTTP/1.1" 200 4016 "-" "Python/3.11 aiohttp/3.9.3"
2024-01-31 00:01:26.846 WARNING  MainThread asyncio:base_events.py:1917 Executing <Task finished name='Task-658' coro=<RequestHandler._handle_request() done, defined at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:442> result=(<Response OK eof>, False) created at /nix/store/i432ay4p7928ii01cycnpy221b90hkbf-python3.11-aiohttp-3.9.3/lib/python3.11/site-packages/aiohttp/web_protocol.py:527> took 0.144 seconds
__________________________ test_diagnostics[HWE-SKT] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff02422a0>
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
hass_client = <function hass_client.<locals>.auth_client at 0x7ffff02422a0>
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
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_switch_lock
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-01-31 00:01:26.919 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-01-31 00:01:26.920 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-01-31 00:01:26.920 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-01-31 00:01:26.925 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-01-31 00:01:26.925 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-01-31 00:01:26.926 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-01-31 00:01:26.927 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-01-31 00:01:26.928 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-01-31 00:01:26.928 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-01-31 00:01:26.929 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-01-31 00:01:26.929 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-01-31 00:01:26.929 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-01-31 00:01:26.930 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-01-31 00:01:26.930 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-01-31 00:01:26.931 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-01-31 00:01:26.940 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-01-31 00:01:26.940 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-01-31 00:01:26.942 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-01-31 00:01:26.943 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-01-31 00:01:26.945 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new button.homewizard entity: button.device_identify
2024-01-31 00:01:26.947 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new number.homewizard entity: number.device_status_light_brightness
2024-01-31 00:01:26.949 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-01-31 00:01:26.950 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-01-31 00:01:26.950 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import
2024-01-31 00:01:26.951 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export
2024-01-31 00:01:26.951 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-01-31 00:01:26.952 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-01-31 00:01:26.953 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device
2024-01-31 00:01:26.953 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_switch_lock
2024-01-31 00:01:26.953 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 41029)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [31/Jan/2024:00:01:26 +0000] "GET /api/diagnostics/config_entry/ceffac1eb1a4e2b48f0ebad5e6d6b50a HTTP/1.1" 200 4017 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-01-31 00:01:26.958 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-01-31 00:01:26.958 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-01-31 00:01:26.960 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-01-31 00:01:26.962 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-01-31 00:01:26.963 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-01-31 00:01:26.965 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-01-31 00:01:26.968 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 41029)>,)> is serving
2024-01-31 00:01:26.974 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [31/Jan/2024:00:01:26 +0000] "GET /api/diagnostics/config_entry/ceffac1eb1a4e2b48f0ebad5e6d6b50a HTTP/1.1" 200 4017 "-" "Python/3.11 aiohttp/3.9.3"
__________________________ test_diagnostics[HWE-WTR] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe31accc0>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe312a250>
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
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe31accc0>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe312a250>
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
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_water_usage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_water_usage
------------------------------ Captured log setup ------------------------------
2024-01-31 00:01:27.038 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-01-31 00:01:27.039 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-01-31 00:01:27.039 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-01-31 00:01:27.043 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-01-31 00:01:27.044 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-01-31 00:01:27.044 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-01-31 00:01:27.045 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-01-31 00:01:27.046 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-01-31 00:01:27.046 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-01-31 00:01:27.046 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-01-31 00:01:27.047 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-01-31 00:01:27.047 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-01-31 00:01:27.047 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-01-31 00:01:27.048 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-01-31 00:01:27.048 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-01-31 00:01:27.057 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-01-31 00:01:27.058 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-01-31 00:01:27.059 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-01-31 00:01:27.060 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-01-31 00:01:27.063 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-01-31 00:01:27.063 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-01-31 00:01:27.064 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_water_usage
2024-01-31 00:01:27.064 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_water_usage
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 37929)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [31/Jan/2024:00:01:27 +0000] "GET /api/diagnostics/config_entry/cd57b28a0ae4c0e717ee8781666328e0 HTTP/1.1" 200 3885 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-01-31 00:01:27.067 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-01-31 00:01:27.068 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-01-31 00:01:27.069 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-01-31 00:01:27.071 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-01-31 00:01:27.072 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-01-31 00:01:27.074 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-01-31 00:01:27.077 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 37929)>,)> is serving
2024-01-31 00:01:27.082 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [31/Jan/2024:00:01:27 +0000] "GET /api/diagnostics/config_entry/cd57b28a0ae4c0e717ee8781666328e0 HTTP/1.1" 200 3885 "-" "Python/3.11 aiohttp/3.9.3"
___________________________ test_diagnostics[SDM230] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe302a160>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe300cf30>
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
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe302a160>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe300cf30>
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
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-01-31 00:01:27.144 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-01-31 00:01:27.145 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-01-31 00:01:27.145 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-01-31 00:01:27.149 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-01-31 00:01:27.150 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-01-31 00:01:27.151 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-01-31 00:01:27.151 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-01-31 00:01:27.152 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-01-31 00:01:27.152 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-01-31 00:01:27.153 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-01-31 00:01:27.153 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-01-31 00:01:27.154 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-01-31 00:01:27.154 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-01-31 00:01:27.154 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-01-31 00:01:27.155 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-01-31 00:01:27.164 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-01-31 00:01:27.165 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-01-31 00:01:27.165 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-01-31 00:01:27.166 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-01-31 00:01:27.170 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-01-31 00:01:27.171 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-01-31 00:01:27.171 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import
2024-01-31 00:01:27.172 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export
2024-01-31 00:01:27.172 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-01-31 00:01:27.173 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-01-31 00:01:27.174 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 33629)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [31/Jan/2024:00:01:27 +0000] "GET /api/diagnostics/config_entry/96f130d49b69894284179d243c296e66 HTTP/1.1" 200 3942 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-01-31 00:01:27.177 INFO     SyncWorker_1 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-01-31 00:01:27.178 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-01-31 00:01:27.179 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-01-31 00:01:27.181 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-01-31 00:01:27.182 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-01-31 00:01:27.185 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-01-31 00:01:27.187 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 33629)>,)> is serving
2024-01-31 00:01:27.193 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [31/Jan/2024:00:01:27 +0000] "GET /api/diagnostics/config_entry/96f130d49b69894284179d243c296e66 HTTP/1.1" 200 3942 "-" "Python/3.11 aiohttp/3.9.3"
___________________________ test_diagnostics[SDM630] ___________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe30ab1a0>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe300f240>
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
hass_client = <function hass_client.<locals>.auth_client at 0x7fffe30ab1a0>
init_integration = <tests.common.MockConfigEntry object at 0x7fffe300f240>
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
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_import
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_total_energy_export
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
INFO:homeassistant.helpers.entity_registry:Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
INFO:homeassistant.helpers.entity_registry:Registered new switch.homewizard entity: switch.device_cloud_connection
------------------------------ Captured log setup ------------------------------
2024-01-31 00:01:27.256 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded homewizard from homeassistant.components.homewizard
2024-01-31 00:01:27.256 INFO     MainThread homeassistant.setup:setup.py:301 Setting up homewizard
2024-01-31 00:01:27.256 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain homewizard took 0.0 seconds
2024-01-31 00:01:27.260 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded button from homeassistant.components.button
2024-01-31 00:01:27.261 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded number from homeassistant.components.number
2024-01-31 00:01:27.262 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded sensor from homeassistant.components.sensor
2024-01-31 00:01:27.262 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded switch from homeassistant.components.switch
2024-01-31 00:01:27.263 INFO     MainThread homeassistant.setup:setup.py:301 Setting up button
2024-01-31 00:01:27.263 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain button took 0.0 seconds
2024-01-31 00:01:27.264 INFO     MainThread homeassistant.setup:setup.py:301 Setting up number
2024-01-31 00:01:27.264 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain number took 0.0 seconds
2024-01-31 00:01:27.264 INFO     MainThread homeassistant.setup:setup.py:301 Setting up sensor
2024-01-31 00:01:27.265 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain sensor took 0.0 seconds
2024-01-31 00:01:27.265 INFO     MainThread homeassistant.setup:setup.py:301 Setting up switch
2024-01-31 00:01:27.265 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain switch took 0.0 seconds
2024-01-31 00:01:27.275 INFO     MainThread homeassistant.components.button:entity_platform.py:346 Setting up homewizard.button
2024-01-31 00:01:27.275 INFO     MainThread homeassistant.components.number:entity_platform.py:346 Setting up homewizard.number
2024-01-31 00:01:27.276 INFO     MainThread homeassistant.components.sensor:entity_platform.py:346 Setting up homewizard.sensor
2024-01-31 00:01:27.277 INFO     MainThread homeassistant.components.switch:entity_platform.py:346 Setting up homewizard.switch
2024-01-31 00:01:27.281 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_ssid
2024-01-31 00:01:27.282 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_wi_fi_strength
2024-01-31 00:01:27.282 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_import
2024-01-31 00:01:27.283 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_total_energy_export
2024-01-31 00:01:27.283 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power
2024-01-31 00:01:27.284 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_1
2024-01-31 00:01:27.284 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_2
2024-01-31 00:01:27.285 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new sensor.homewizard entity: sensor.device_active_power_phase_3
2024-01-31 00:01:27.286 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:714 Registered new switch.homewizard entity: switch.device_cloud_connection
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
INFO:homeassistant.setup:Setup of domain http took 0.0 seconds
INFO:homeassistant.setup:Setting up diagnostics
INFO:homeassistant.setup:Setup of domain diagnostics took 0.0 seconds
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 36625)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [31/Jan/2024:00:01:27 +0000] "GET /api/diagnostics/config_entry/4588f773fc8c1fb2a090f817a909de50 HTTP/1.1" 200 3947 "-" "Python/3.11 aiohttp/3.9.3"
------------------------------ Captured log call -------------------------------
2024-01-31 00:01:27.290 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded diagnostics from homeassistant.components.diagnostics
2024-01-31 00:01:27.291 INFO     SyncWorker_0 homeassistant.loader:loader.py:651 Loaded http from homeassistant.components.http
2024-01-31 00:01:27.292 INFO     MainThread homeassistant.setup:setup.py:301 Setting up http
2024-01-31 00:01:27.295 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain http took 0.0 seconds
2024-01-31 00:01:27.295 INFO     MainThread homeassistant.setup:setup.py:301 Setting up diagnostics
2024-01-31 00:01:27.298 INFO     MainThread homeassistant.setup:setup.py:352 Setup of domain diagnostics took 0.0 seconds
2024-01-31 00:01:27.300 INFO     MainThread asyncio:base_events.py:1553 <Server sockets=(<asyncio.TransportSocket fd=13, family=2, type=1, proto=0, laddr=('127.0.0.1', 36625)>,)> is serving
2024-01-31 00:01:27.306 INFO     MainThread aiohttp.access:web_log.py:211 127.0.0.1 [31/Jan/2024:00:01:27 +0000] "GET /api/diagnostics/config_entry/4588f773fc8c1fb2a090f817a909de50 HTTP/1.1" 200 3947 "-" "Python/3.11 aiohttp/3.9.3"
=============================== warnings summary ===============================
tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-P1]
  /nix/store/2vip3cppaxyjyrymphhwm3p5iq1iacgm-python3.11-acme-2.7.4/lib/python3.11/site-packages/acme/crypto_util.py:372: DeprecationWarning: X509Extension support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
    extensions: Optional[List[crypto.X509Extension]] = None,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
5 snapshots failed. 322 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-P1] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-SKT] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[HWE-WTR] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[SDM230] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/homewizard/test_diagnostics.py::test_diagnostics[SDM630] - AssertionError: assert [+ received] == [- snapshot]
=================== 5 failed, 68 passed, 1 warning in 7.46s ====================
```
But at least `home-assistant.python.pkgs.python-homewizard-energy` builds after merging this.
