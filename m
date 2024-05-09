From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/79] updates
Date: Thu, 09 May 2024 22:31:04 +0000
Message-ID: <310445.patch.3512d096bcb9@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/3512d096bcb9bf599fac283ff9e2bc426da9e8b1
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                                     | 289 ++++++++----------
 ...raven_rgi_modern_blueye_xwerx_bw_1000h.png | Bin 0 -> 61079 bytes
 media/logo_block_wide_rgi_xwerx_bw_1000w.png  | Bin 0 -> 23843 bytes
 3 files changed, 124 insertions(+), 165 deletions(-)
 create mode 100644 media/logo_block_raven_rgi_modern_blueye_xwerx_bw_1000h.png
 create mode 100644 media/logo_block_wide_rgi_xwerx_bw_1000w.png

diff --git a/README.md b/README.md
index 16d73f20c5ea..5d2251247978 100644
--- a/README.md
+++ b/README.md
@@ -2,164 +2,90 @@
   <img src="./media/botnix_simple_narrow_bw_1000w.png" width="67%" alt="Botnix logo" />
 </p>
 
-<!--
-## Build Status
-[![Botnix Build](https://github.com/nervosys/botnix/actions/workflows/test_build.yml/badge.svg)](https://github.com/nervosys/botnix/actions/workflows/test_build.yml)
--->
+<p align="center" width="100%">  
+  <a alt="Botnix Build"
+    href="https://github.com/nervosys/Botnix/actions/workflows/test_build.yml">
+    <img src="https://github.com/nervosys/Botnix/actions/workflows/test_build.yml/badge.svg">
+  </a>
+</p>
 
-# The operating system for autonomous systems
+<h1 align="center">The operating system for autonomous systems</h1>
 
 ## Announcements
 
-* *Hello, world!* We have launched after a year in research and development.
+* We are working on our first major release: `Botnix 1.0 Torbjörn` (pronounced *torr-beyourn*, meaning "Bear of Thor") &#128059;
 * `Botnix` works out-of-the-box using standard `NixOS` conventions and is currently in active development.
-* We are working on our first major release: `Botnix 1.0 Torbjörn` (pronounced *torr-beyourn*, meaning "Bear of Thor")
-* Join us in building the future of robot operating systems!
+* Join us in building the future of robot operating systems! See the [Contributing](#contributing) section.
+
+## Vision
+
+> "The first era of operating systems (OSes) was defined by the punchcard, while the second, third, and fourth were defined by the keyboard, mouse, and touchscreen, respectively. With Botnix, we begin a fifth era defined by artificial intelligence (AI) and predictive programs for powerful and diverse user and computer interaction. The rise of the hybrid computer architecuture and modern compiler infrastructure together provide the ideal foundation to forge a new era of the AI-OS." [-Dr. Adam Erickson, 2024](#)
 
 ## Introduction
 
-`Botnix` is the first operating system (OS) and Linux distribution for multi-agent and -domain
-*autonomous systems*, *intelligent robotic systems*, or [*embodiment*](https://arxiv.org/abs/2103.04918)
-as it is known in the artificial intelligence (AI) research community. `Botnix` stands for
-"Robot Linux" or "Robotics Linux". **Our goal is to create the ideal OS for intelligent robotic
-systems in-the-wild**, built on the widely deployed and field-tested Linux kernel and the
-powerful Nix [software deployment model](https://edolstra.github.io/pubs/phd-thesis.pdf).
-`Botnix` provides the `Botpkgs` or "Bot packages" software repository, a domain-specific subset
-of the 80,000+ packages found in the [Nixpkgs](https://github.com/nixos/nixpkgs/) repository.
-`Botnix` is a single-purpose, battle-hardened variant of `NixOS` using the same declarative
-design. It is a production-grade OS that supports state-of-the-art research in AI for robotics.
-
-`Botnix` is designed with the future in mind. As a community of
-[Builders](https://a16z.com/its-time-to-build/), we aim to accelerate the development and
-deployment of AI for robotics. The `Botnix` software and community are free and open-source.
-We welcome contributions from all individuals, organizations, and industries. *We are grateful
-for your support!*
+`Botnix` is the first operating system (OS) and Linux distribution for multi-agent and -domain *autonomous systems*, *intelligent robotic systems*, or [*embodiment*](https://arxiv.org/abs/2103.04918) as it is known in the artificial intelligence (AI) research community. `Botnix` stands for "Robot Linux" or "Robotics Linux". **Our goal is to create the ideal OS for intelligent robotic systems in-the-wild**, built on the widely deployed and field-tested Linux kernel and the powerful Nix [software deployment model](https://edolstra.github.io/pubs/phd-thesis.pdf). `Botnix` provides the `Botpkgs` or "Bot packages" software repository, a domain-specific subset of the 80,000+ packages found in the [Nixpkgs](https://github.com/nixos/nixpkgs/) repository. `Botnix` is a single-purpose, battle-hardened variant of `NixOS` using the same declarative design. It is a production-grade OS that supports state-of-the-art research in AI for robotics.
 
-## Background
+`Botnix` is designed with the future in mind. As a community of [Builders](https://a16z.com/its-time-to-build/), we aim to accelerate the development and deployment of AI for robotics. The `Botnix` software and community are free and open-source. We welcome contributions from all individuals, organizations, and industries. *We are grateful for your support!*
+
+## Operational Modes
+
+The Botnix OS will be available in three different variants:
+
+* Agent
+* Orchestrator
+* Simulator (via [AutonomySim](https://github.com/nervosys/AutonomySim))
+* Developer
 
-While compute and energy constraints have historically limited
-robotic systems to legacy real-time OSes running on underpowered microcontrollers, these
-constraints are rapidly vanishing with development of new low-power
-[processor architectures](https://riscv.org/),
-[domain-specific accelerators](https://dl.acm.org/doi/10.1145/3350755.3400252),
-[unified memory](https://arxiv.org/abs/2304.12149), and
-[high-speed interconnects](https://www.uciexpress.org/), as demonstrated by the
-[NVIDIA Grace Hopper Superchip](https://www.nvidia.com/en-us/data-center/grace-hopper-superchip/),
-[Apple M1 system-on-chip (SoC)](https://www.apple.com/newsroom/2020/11/apple-unleashes-m1/),
-and [AMD chiplet technology](https://ieeexplore.ieee.org/document/9499852). This
-revolution in computing is powering a new Age of Embodied Intelligence. *We aim to be the
-operating system (OS) of the robotics revolution*.
-
-**Embodied AI**: `Botnix` is intended to be the first OS with native, batteries-included
-support for robotics and artificial intelligence (AI) at both the high- and low-level. We
-aim to bring the robotics and AI software ecosystems out of piecemeal, standalone packages
-and libraries and into a cohesive whole at the OS level. This includes boilerplate
-interfaces necessary to communicate between popular software systems used in different
-robotics domains. We further aim to provide tools for physical intuition, such as real-time
-internal physics engines for hybrid neurosymbolic AI inference.
-
-**RoboDevSecOps**: `Botnix` aims to be the ideal OS for AI and robotics developer-security-operations
-or [RoboDevSecOps](https://about.gitlab.com/topics/devsecops/), as the safety of deployed systems
-is a primary consideration in AI and robotics alike. More than a package manager, the powerful
-[Nix system](https://nixos.org/) enables us to provide a simple, declarative, stateful,
-reproducible OS with native depedency isolation (think of it as built-in containers),
-cloud over-the-air (OTA) updates, and rollbacks. We aim to buttress this system with robust
-kernel-hardening, penetration testing, monitoring, and CVE notification systems.
-
-**Inclusive Community**: Any open-source project is only as good as its community. To
-make our shared vision a reality, we are creating a new community of talented contributors.
-We strive to create a community where all individuals, organizations, and viewpoints are
-welcome. We default to protecting your rights. To do so, we ask that all contributors make
-an effort to comply with the same well-defined [Code of Conduct](./CODE_OF_CONDUCT.md).
-Unlike other communities, we are not here to censor your speech by a set of abtrirary,
-ill-defined rules. Your voice matters to us. *We want your opinions*.
+At present, we are focusing on the `Agent Mode`. Each of the modes reflects different use cases within the realm of autonomous systems.
+
+## Getting Started
+
+Coming soon.
+
+## Documentation
+
+Coming soon.
 
 ## Why Botnix?
 
-Like many of you, we are thrilled about recent advances in open-source AI and robotics,
-but have run across some challenges along the way:
-
-1. The [Robot Operating System (ROS)](https://www.ros.org/) is not an OS at all, but
-   rather, a collection of software packages. Getting ROS installed and configured for a
-   particular OS can be a hassle. This increases the time needed to get up and running.
-   ROS also provides no little to no tools to manage robot sofware deployment, requiring
-   third-party tools with additional complexity and constraints.
-2. [RoboStack](https://robostack.github.io/) is a step in the right direction by using
-   the Conda package manager for dependency management in C/C++ and Python projects.
-   Unfortunately, it is an incomplete solution that introduces yet another package manager
-   to be managed.
-3. Configuring a machine for AI development and/or deployment can still be a significant
-   burden. Common challenges include installing mutually compatible graphics drivers, CUDA
-   libraries, and deep learning frameworks. An entirely separate package manager such as
-   [conda](https://docs.conda.io/en/latest/) or
-   [micromamba](https://mamba.readthedocs.io/en/latest/) is often used for dependecy
-   management. If we begin with the 'right' package manager (e.g., `Nix`), all of this added
-   complexity becomes unnecessary.
-4. Popular flight control system (FCS) software (e.g., ArduPilot, PX4, BetaFlight) projects
-   remain focused on microcontroller-based real-time OSes for unmanned aircraft systems (UAS).
-   ArduPilot and PX4 are based on [ChibiOS](https://www.chibios.org/dokuwiki/doku.php) and
-   Apache [NuttX](https://nuttx.apache.org/), respectively, two hard real-time OSes designed
-   for microcontrollers. Because of this, ArduPilot- and PX4-based systems still must rely
-   on separate Linux companion computers for the heavy lifting. *This is not the way*.
-5. [ROS-O](https://github.com/ros-o/ros-o/), or `ROS One`, aims to make it easier to deploy
-   `ROS` by providing patches for popular operating systems and package managers. `ROS-O` is
-   not an operating system and is limited to ROS deployment, making it a piecemeal solution.
-6. [Debian](https://www.debian.org/) 12 ("bookworm") is our favorite release to date, but it
-   remains a traditional Linux OS poorly suited to our use case.
-7. While [Ubuntu](https://ubuntu.com/robotics/) is the most popular Linux OS, and Ubuntu Core
-   is intended for robotics among other things, it has all of the limitations of Debian plus
-   proprietary Snaps, a closed source, and a high price. *Robotics should be open to everyone*.
-8. [The Yocto Project](https://www.yoctoproject.org/) and the related
-   [OpenEmbedded layers for ROS](https://github.com/ros/meta-ros) is a major step in the
-   right direction, but OSes must be hand-crafted and lack the powerful Nix system for
-   configuring and deploying robotic systems, which we call RoboDevSecOps.
-9. [OSTree](https://ostreedev.github.io/ostree/) is yet another solution designed without
-   robotics in mind that must be arduously adapted to our use case.
-10. [GNU Guix](https://guix.gnu.org/) is the next best thing to `NixOS` with some theoretical
-   advantages. In practice though, we found `Guix` to be less reliable and supported than
-   `NixOS`. While the potential there, we were more comfortable moving forward with the large
-   and rapidly growing `Nix` community.
-11. We love unikernels or Library operating systems (libOSes), but they are often slow and
-   painful to deploy using common tools. Thankfully `Nix` can automate the process. That's
-   right, you can use `Nix` to
-   [build and deploy unikernels](https://tarides.com/blog/2022-12-14-hillingar-mirageos-unikernels-on-nixos/).
-   The two systems are not mutually exclusive.
-
-After careful consideration, we decided that the focus of `Botnix` substantially differs from
-that of `NixOS` and other communities, given our sole focus on AI for robotics. There are
-numerous drivers and applications that are relevant to a general-purpose OS, but not to our
-use case. Removing this overhead allows us to be more efficient. We want to accelerate robotics,
-and to do so, we must be focused.
+Like many of you, we are thrilled about recent advances in open-source AI and robotics, but have run across some challenges along the way:
+
+1. The [Robot Operating System (ROS)](https://www.ros.org/) is not an OS at all, but rather, a collection of software packages. Getting ROS installed and configured for a particular OS can be a hassle. This increases the time needed to get up and running. ROS also provides no little to no tools to manage robot sofware deployment, requiring third-party tools with additional complexity and constraints.
+2. [RoboStack](https://robostack.github.io/) is a step in the right direction by using the Conda package manager for dependency management in C/C++ and Python projects. Unfortunately, it is an incomplete solution that introduces yet another package manager to be managed.
+3. Configuring a machine for AI development and/or deployment can still be a significant burden. Common challenges include installing mutually compatible graphics drivers, CUDA libraries, and deep learning frameworks. An entirely separate package manager such as [conda](https://docs.conda.io/en/latest/) or [micromamba](https://mamba.readthedocs.io/en/latest/) is often used for dependecy management. If we begin with the 'right' package manager (e.g., `Nix`), all of this added complexity becomes unnecessary.
+4. Popular flight control system (FCS) software (e.g., ArduPilot, PX4, BetaFlight) projects remain focused on microcontroller-based real-time OSes for unmanned aircraft systems (UAS). ArduPilot and PX4 are based on [ChibiOS](https://www.chibios.org/dokuwiki/doku.php) and Apache [NuttX](https://nuttx.apache.org/), respectively, two hard real-time OSes designed for microcontrollers. Because of this, ArduPilot- and PX4-based systems still must rely on separate Linux companion computers for the heavy lifting. *This is not the way*.
+5. [ROS-O](https://github.com/ros-o/ros-o/), or `ROS One`, aims to make it easier to deploy `ROS` by providing patches for popular operating systems and package managers. `ROS-O` is not an operating system and is limited to ROS deployment, making it a piecemeal solution.
+6. [Debian](https://www.debian.org/) 12 ("bookworm") is our favorite release to date, but it remains a traditional Linux OS poorly suited to our use case.
+7. While [Ubuntu](https://ubuntu.com/robotics/) is the most popular Linux OS, and Ubuntu Core is intended for robotics among other things, it has all of the limitations of Debian plus proprietary Snaps, a closed source, and a high price. *Robotics should be open to everyone*.
+8. [The Yocto Project](https://www.yoctoproject.org/) and the related [OpenEmbedded layers for ROS](https://github.com/ros/meta-ros) is a major step in the right direction, but OSes must be hand-crafted and lack the powerful Nix system for configuring and deploying robotic systems, which we call RoboDevSecOps.
+9. [OSTree](https://ostreedev.github.io/ostree/) is yet another solution designed without robotics in mind that must be arduously adapted to our use case.
+10. [GNU Guix](https://guix.gnu.org/) is the next best thing to `NixOS` with some theoretical advantages. In practice though, we found `Guix` to be less reliable and supported than `NixOS`. While the potential there, we were more comfortable moving forward with the large and rapidly growing `Nix` community.
+11. We love unikernels or Library operating systems (libOSes), but they are often slow and painful to deploy using common tools. Thankfully `Nix` can automate the process. That's right, you can use `Nix` to [build and deploy unikernels](https://tarides.com/blog/2022-12-14-hillingar-mirageos-unikernels-on-nixos/). The two systems are not mutually exclusive.
+
+After careful consideration, we decided that the focus of `Botnix` substantially differs from that of `NixOS` and other communities, given our sole focus on AI for robotics. There are numerous drivers and applications that are relevant to a general-purpose OS, but not to our use case. Removing this overhead allows us to be more efficient. We want to accelerate robotics, and to do so, we must be focused.
 
 Last, we felt that the Apache 2.0 license might be better suited to commercial adoption.
 
 ## Manuals
 
-* [Botnix Manual]() - TBA
-* [Botpkgs Manual]() - TBA
+* [Botnix Manual]() - coming soon
+* [Botpkgs Manual]() - coming soon
 * [NixOS Manual](https://nixos.org/nixos/manual/) - how to install, configure, and maintain a purely-functional Linux distribution
 * [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
 * [Nix Manual](https://nixos.org/nix/manual/) - how to write Nix expressions (programs), and how to use Nix command line tools
 
-## Communities
-
-* [Botnix Discord](https://discord.gg/FA4UjaB7/) (a migration to Discourse is in discussion)
-* [NixOS Discourse](https://discourse.nixos.org/)
-* [NixOS Weekly](https://weekly.nixos.org/)
-* [NixOS community wiki](https://nixos.wiki/)
-* [NixOS community contact](https://nixos.wiki/wiki/Get_In_Touch#Chat) (Discord, Telegram, IRC, etc.)
-
 ## Related Projects
 
 All official `NixOS` project sources are maintained at the [NixOS organization](https://github.com/NixOS/) on GitHub:
 
+* [AutonomySim](https://github.com/nervosys/AutonomySim/) - the simulation engine for autonomous systems
 * [Nix](https://github.com/NixOS/nix/) - a purely functional package manager
 * [NixOps](https://github.com/NixOS/nixops/) - a tool to remotely deploy NixOS machines
-* [nixos-hardware](https://github.com/NixOS/nixos-hardware/) - NixOS profiles to optimize settings for different hardware
+* [NixOS hardware](https://github.com/NixOS/nixos-hardware/) - NixOS profiles to optimize settings for different hardware
 * [Nix RFCs](https://github.com/NixOS/rfcs/) - the formal process for making substantial changes to the community
 * [NixOS homepage](https://github.com/NixOS/nixos-homepage/) - the [NixOS.org](https://nixos.org/) website
-* [hydra](https://github.com/NixOS/hydra/) - the NixOS continuous integration (CI) system
 * [NixOS Artwork](https://github.com/NixOS/nixos-artwork/) - the NixOS artwork
+* [Hydra](https://github.com/NixOS/hydra/) - the NixOS continuous integration (CI) system
 
 ## Continuous Integration and Deployment (CI/CD)
 
@@ -182,49 +108,33 @@ All official `NixOS` project sources are maintained at the [NixOS organization](
 Artifacts successfully built with Hydra are published to the `Nixpkgs` [https://cache.nixos.org/](cache).
 When building and testing succeed, the `Nixpkgs` expressions are distributed via [Nix channels](https://nixos.org/manual/nix/stable/package-management/channels.html).
 
+## Join the Community
+
+For updates or answers to your questions, join our GitHub Discussion group [here](https://github.com/nervosys/Botnix/discussions) or our Discord channel [here](https://discord.gg/FA4UjaB7/).
+
+For information on becoming a contributor, see the following section.
+
 ## Contributing
 
-`Botnix` implements a Linux distribution for AI and robotics based on `NixOS`, `Nixpkgs`, and `Nix`.
+`Botnix` implements a Linux distribution for AI and robotics based on `NixOS`, `Nixpkgs`, and `Nix`. In essence, `Botnix` and `Botpkgs` represent a paired down, domain-specific, security hardened, real-time variant of `NixOS` and `Nixpkgs` with first class support for artificial intelligence (AI) and popular robotics workflows.
+
+Community contributions are *strongly encouraged* via GitHub Issues and Pull Requests. For more information about contributing to the project, please visit the [contributing page](https://github.com/nervosys/botnix/blob/master/CONTRIBUTING.md).
+
 The [GitHub Insights](https://github.com/nervosys/botnix/pulse/) page gives a sense of the project activity.
 
-Community contributions are *strongly encouraged* via GitHub Issues and Pull Requests.
+### Project Structure
 
-For more information about contributing to the project, please visit the [contributing page](https://github.com/nervosys/botnix/blob/master/CONTRIBUTING.md).
+Coming soon.
 
-## Roadmap
+## References
 
-1. Create `Botpkgs` and make it the default package repository
-2. Create OS flavours for Agent, Orchestrator, and Simulator operational models
-3. Add packages, drivers for robotics and AI
-4. Add packages for physics engines (embodiment) and game engines (self-simulation)
-5. Add boilerplate interfaces for inter-modal communication
-6. Add hardware and software security systems
-7. Add robot operations or fleet management systems
-8. Add labeled and unlabeled datasets, autolabeling systems
+A manuscript on the design and implementation of `Botnix` is forthcoming.
 
-## Tasks
+## Roadmap
 
-- [ ] Reduce to domain-specific security-audited packages
+- [x] Remove bloat not application to intelligent robotic systems, focus on a single desktop environment (Gnome)
+- [ ] Create `Botpkgs` reduced to domain-specific security-audited packages
 - [ ] Create OS flavours with sane defaults: Agent, Orchestrator, Simulator
-- [ ] Add pinned libraries, APIs, tools for artificial intelligence (AI) in robotics
-- [ ] Add packages for robotics: ROS2, Gazebo, Meta HomeRobot, [AutonomySim](https://github.com/nervosys/AutonomySim/)
-- [ ] Add packages for flight control: PX4, ArduPilot, MAVLink, BetaFlight, OpenPilot/LibrePilot, dRehmFlight, Flightmare
-- [ ] Add packages for self-driving car control: openpilot, Autoware, CARLA, Vista, Aslan, OpenPodcar/ROS
-- [ ] Add packages for game engines: Unreal Engine 5, Unity, NVIDIA IsaacSim, Meta HabitatSim
-- [ ] Add packages for physics engines: PhysX, Bullet, MuJoCo, DART, Drake, Havok, ODE
-- [ ] Add packages for differentiable physics: TDS, Dojo, Brax, Nimble, NVIDIA Warp
-- [ ] Add packages for flight dynamics modeling: JSBSim
-- [ ] Add boilerplate interfaces for multi-domain robotic system communication (e.g., ROS <> PX4)
-- [ ] Add embodied AI agent datasets
-- [ ] Add packages for security CVE notification system
-- [ ] Add packages for robot penetration testing or hacking
-- [ ] Add packages for fleet management or robot operations (RobOps): InOrbit, Foxglove Studio
-- [ ] Add packages for monitoring and alerts: Prometheus, Apache Kafka
-- [ ] Add packages for data visualization: Grafana, browser (D3, WebGL, v8/Electron)
-- [ ] Update automated tests
-<!--
-- [ ] Add embodied AI agent datasets:
-  - [ ] Habitat Synthetic Scenes Dataset (HSSD)
 - [ ] Add pinned libraries, APIs, tools for artificial intelligence (AI) in robotics
   - [ ] C++ (C++20: gcc-12, clang-17)
   - [ ] Rust 1.73.0, Ferrocene
@@ -241,15 +151,64 @@ For more information about contributing to the project, please visit the [contri
   - [ ] Speech recognition: OpenAI Whisper
   - [ ] Hybrid neural networks: see differentiable physics, programming languages
   - [ ] Probabilistic programming: Pyro
--->
+  - [ ] Add packages for robotics: ROS2, Gazebo, Meta HomeRobot, [AutonomySim](https://github.com/nervosys/AutonomySim/)
+  - [ ] Add packages for flight control: PX4, ArduPilot, MAVLink, BetaFlight, OpenPilot/LibrePilot, dRehmFlight, Flightmare
+  - [ ] Add packages for self-driving car control: openpilot, Autoware, CARLA, Vista, Aslan, OpenPodcar/ROS
+- [ ] Add packages for physics engines (embodiment) and game engines (self-simulation)
+  - [ ] Add packages for game engines: Unreal Engine 5, Unity, NVIDIA IsaacSim, Meta HabitatSim
+  - [ ] Add packages for physics engines: PhysX, Bullet, MuJoCo, DART, Drake, Havok, ODE
+  - [ ] Add packages for differentiable physics: TDS, Dojo, Brax, Nimble, NVIDIA Warp
+  - [ ] Add packages for flight dynamics modeling: JSBSim
+- [ ] Add boilerplate interfaces for inter-modal communication
+  - [ ] Add boilerplate interfaces for multi-domain robotic system communication (e.g., ROS <> PX4)
+- [ ] Add hardware and software security systems
+- [ ] Add robot operations or fleet management systems
+- [ ] Add labeled and unlabeled datasets, autolabeling systems
+  - [ ] Habitat Synthetic Scenes Dataset (HSSD)
+- [ ] Add packages for security CVE notification system
+- [ ] Add packages for robot penetration testing or hacking
+- [ ] Add packages for fleet management or robot operations (RobOps): InOrbit, Foxglove Studio
+- [ ] Add packages for monitoring and alerts: Prometheus, Apache Kafka
+- [ ] Add packages for data visualization: Grafana, browser (D3, WebGL, v8/Electron)
+- [ ] Update automated tests
+
+## Sponsors
+
+* [Nervosys](https://nervosys.ai/): *"Accelerating the development of robotic general intelligence"*
 
 ## Donations
 
-`Botnix` is made possible by the Linux Foundation, NixOS Foundation, [Nervosys](https://nervosys.ai/), and countless contributors to related projects.
+`Botnix` is made possible by [Nervosys](https://nervosys.ai/), the Linux Foundation, NixOS Foundation, and countless contributors to related projects.
+
+We need your support to ensure the success of `Botnix` development. Reach out to us at opensource@nervosys.ai to learn how you can support this project.
 
-We need your support to ensure the success of `Botnix` development.
+## Background
+
+While compute and energy constraints have historically limited robotic systems to legacy real-time OSes running on underpowered microcontrollers, these constraints are rapidly vanishing with development of new low-power [processor architectures](https://riscv.org/), [domain-specific accelerators](https://dl.acm.org/doi/10.1145/3350755.3400252), [unified memory](https://arxiv.org/abs/2304.12149), and [high-speed interconnects](https://www.uciexpress.org/), as demonstrated by the [NVIDIA Grace Hopper Superchip](https://www.nvidia.com/en-us/data-center/grace-hopper-superchip/), [Apple M1 system-on-chip (SoC)](https://www.apple.com/newsroom/2020/11/apple-unleashes-m1/), and [AMD chiplet technology](https://ieeexplore.ieee.org/document/9499852). This revolution in computing is powering a new Age of Embodied Intelligence. *We aim to be the operating system (OS) of the robotics revolution*.
+
+**Embodied AI**: `Botnix` is intended to be the first OS with native, batteries-included support for robotics and artificial intelligence (AI) at both the high- and low-level. We aim to bring the robotics and AI software ecosystems out of piecemeal, standalone packages and libraries and into a cohesive whole at the OS level. This includes boilerplate interfaces necessary to communicate between popular software systems used in different robotics domains. We further aim to provide tools for physical intuition, such as real-time internal physics engines for hybrid neurosymbolic AI inference.
+
+**RoboDevSecOps**: `Botnix` aims to be the ideal OS for AI and robotics developer-security-operations or [RoboDevSecOps](https://about.gitlab.com/topics/devsecops/), as the safety of deployed systems is a primary consideration in AI and robotics alike. More than a package manager, the powerful [Nix system](https://nixos.org/) enables us to provide a simple, declarative, stateful, reproducible OS with native depedency isolation (think of it as built-in containers), cloud over-the-air (OTA) updates, and rollbacks. We aim to buttress this system with robust kernel-hardening, penetration testing, monitoring, and CVE notification systems.
+
+**Inclusive Community**: Any open-source project is only as good as its community. To make our shared vision a reality, we are creating a new community of talented contributors. We strive to create a community where all individuals, organizations, and viewpoints are welcome. We default to protecting your rights. To do so, we ask that all contributors make an effort to comply with the same well-defined [Code of Conduct](./CODE_OF_CONDUCT.md). Unlike other communities, we are not here to censor your speech by a set of abtrirary, ill-defined rules. Your voice matters to us. *We want your opinions*.
+
+## Code of Conduct
+
+The Botnix [Code of Conduct](CODE_OF_CONDUCT.md) is based on the _Contributor Covenant version 2.1_, itself inspired by the Mozilla standards. The original unmodified covenant can be found [here](https://www.contributor-covenant.org/version/2/1/code_of_conduct.html). The changes made better reflect the core value of our organization in preserving freedom.
+
+For answers to common questions about this code of conduct, see the [FAQ](https://www.contributor-covenant.org/faq). Translations are available [here](https://www.contributor-covenant.org/translations).
+
+Contact us through [GitHub Discussions](https://github.com/nervosys/Botnix/discussions) with any additional questions or comments, so that we may maintain transparency in adopting community guidelines.
 
 ## License
 
-`Botnix` is licensed under the [Apache 2.0 License](LICENSE). The software it deploys may be
-licensed under a variety schemes, from open- to closed-source.
+`Botnix` is licensed under the [Apache 2.0 License](LICENSE). The software it deploys may be licensed under a variety schemes, from open- to closed-source.
+
+Any and all sublicenses can be found [here](sublicenses/).
+
+<p align="center">
+  <br>
+  <img src="./media/logo_block_raven_rgi_modern_blueye_xwerx_bw_1000h.png" width="40%" alt="xwerx logo">
+  <br>
+  TM 2024 &copy; Nervosys, LLC
+</p>
diff --git a/media/logo_block_raven_rgi_modern_blueye_xwerx_bw_1000h.png b/media/logo_block_raven_rgi_modern_blueye_xwerx_bw_1000h.png
new file mode 100644
index 0000000000000000000000000000000000000000..5e92fe1f6e97443e3943d2de8047a7852dcd7d7e
GIT binary patch
literal 61079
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
ZS6u&LPu<xS!VC-y44$rjF6*2UngCPw=kfpm

literal 0
HcmV?d00001

diff --git a/media/logo_block_wide_rgi_xwerx_bw_1000w.png b/media/logo_block_wide_rgi_xwerx_bw_1000w.png
new file mode 100644
index 0000000000000000000000000000000000000000..97246978954a29d138b2d092075d6e5f2c782c51
GIT binary patch
literal 23843
zcmeAS@N?(olHy`uVBq!ia0y~yV1B{Cz}UsX#K6EHko4y?0|NtRfk$L90|VC^5N5n^
zezhtCg93x6i(^Q|oVR!DLqfjKwf}efz1eMso9n)8W?zwRKf9sM>5jySGv600s+ftb
zbm_g=e?!CM>E`==hm^jVENWTo^x0STtAxO1VNGr;TTN4e-VcVJS06AL_HJ@{?6V=t
zd%xf$6YrUp%agV<e#`kTv%fy3e9xVqrO(gR?!UkO`<c&$f0Sn>zU!`jf2Z>9_u9Sj
z@AdC~ow{3;0R$Gj{Vya7VlXhcv>gGn9GE=rFoJ|s8b$>e7#IdTJU*meWaLObKU3d|
zW$(lO_5Oao-F;1~Z%SrLW@av0JVTMOAC&$)6bpsRZy)|PZClvIz%v2S!Nm`zHZNNI
zAnX3Ty|2BzUEK?hPdL80;-t{UKv3ked|bMFU(xm#5=T5d{j6?ZpPs$BlP{&MU9P6!
z$FGhT8Wxe;wtP6d{hpZYQJzX}@g4f{g0ifj&=Ba1er#uH8XFj>XT`Ob+1GcG^8*!C
z%a<1x9$vI~M&kO*oohhJ=)|w?{XdExg`NI$@AdCT{q=vYU0S+`d8cyryE_l#<M&p*
zHDAP>xNhCHZzrFgc6BdoKmS^{^4m@O|3B?r*+JeBh<P;a)Cvx<Ge7p+Ywg#Ok^bJv
z*P>W`?$1GPaaVW4!;_lw_t_h0Sb;KQ!vvx2A#SFYrm=gsMwN&dFIl?$`ZXJUE3R#G
zcF$SlJY(U~osyB(3=9kc(=RMFT6Mne`_KDJmgz<82q;k~*NNEiA*cR+`u^WBB?>+^
zo728-yA^dY@Xo`}RsSFU|JiO|Yp7`@z`(%JP$0B7#BJ)NIVLr4qoS&Iy>NIJ@LT9u
zyz|GKl9}RmI~=mY?W3cL*8FaHp#chEC66ybl2@NxDe*j6busYFgzU{ztz{N1-Vm32
z_VbcW-xkZtp18%xz~I0oQMmu{@!!(gt5><W8#>R~TB>fLZhG#U0RscW5yPGx_cyM8
zs5<|;wpEwpqcv-*v$JQv5J+30v)<tv9|Hr!CWl9L$8YRdUv;{8(c&2kH>`Lu({#0~
zdm^uUq~ywNv-jHCuKQL7iE@e7Aj!S+|6kd<Zc9jsNcj=>=<hcrGw0WQTKPgF?L_nr
zhSy7&7#JE{3?8iu-<@o|vT5dzjMw|}&&OR<1f{2DaJ)Wg68x?plbWiVyLQpy8IG??
zZN;BH|N3>mwpEw)qperfK#n$7d3SJb)n}K)z=<z3-c2yS?gLI@?yGjmx*9PsFeoTb
zImNPl>8_{}4&xKIukF3_P+{uU?Iz~R+3XAq43ddQY*m_AjW3zXo}V}Q>+03vko0kO
zp1J=qc5zV9N)+;+yn4^>$;XbqB(|5gc3ppaN7JfB(k$;z1K5!&tw(I<bafS7R6L^)
z9{oMlo7>a$n$4|?g};2(Ln6lqlsrF8cRlWK{r%p3`u~0$&)1FBvYKEmS6_4S_4@KZ
zFS|W2Ho8ohG^b?QbDvYT-#hr8n9aYwdtHj{-@k02q{QWRM>(T-r-$g76PK?2{rT$E
zmM<k21MdXxeQJ4Ad?P3zS=vvooOrYN8Gqak4XZB6j_sw(w;ivlu9~)f(y}8Qpm5Nb
za?0gf_4@buLBZlWF&ZH2&z*ex;?0lG^Zy5zC>-2*>(-`c=R{?X%B~Ju`|I!#Xv#`z
z3X*g#yK?>ap16yFcN}-F{cW5bHaTkds!e;G*2&ERg^=UIkYg)ce^%E1ec#oW#MYF1
zH$8nx?2iXbb6=HJhR*@z<O_}~djjYGeOH{tYW)5D+~2oeukY?lVtd}LulMhnIjFpN
z73yFA?dJ?gi0L#4e%A<)_6rkvdh^nx<h$xF?uF7@Emv+eHD!;pgk(g9Y=y%9bH>?W
z@-JVA$R3roTW?-{&qisfg82Vbh3jd;vPW~5eB%L?B5wk;gy*ilURPWncI{8QoRI8^
zT+Q!yK41TS=kvLl#*3H(Wl~f7KJ_kIyyNl9<>7TUpE{wgXcqjwLQrSM$><#iYJYYe
zU`R_}Qv2!Tawg^rnVEV24qnS$v>4?74MMjZ-Ewp8e0TcG@9J*ooShx*RW#`U!?(9L
zwF_Qb*{v^+KkN-vD&duS<^vC}?XCpIxu$JK`~H3PU*BKR*4C0!8(4SGyZ3i%j@62;
zPrc3J`kj5CvgtsQ##BSiYQJmi*Tsp-9_4YmwQISGI&b`Lx8(&dGTe`s?{_cB)B+V5
z5eY}`F0uFV>8bs;dwJM85!n;6|8-5j{@?Rc?0IkAzvJ~WfA{|rf8N{n@ye;?|Gpeu
z0`cXV_9J&~vRI8j%U5OmxE{Vf?l<pt-L&&3U)eb>?cTFUW9n1U{WkUr;KGkVEkH|H
zILn)_FfZ=k=lQ#?O`Z1XW|+%fTies&YsJ82HiNcAVgE^#bbh;HTWNjT*;n%a_Ujkj
znBcf{sp|gkzg*lI85kH2aJk({o;qnx$+q?V=eibhP2cwJ%CjZcu3eF-c)9@MKnW-L
z?-9O!zTqKLKxu|A_wM}l>y}O4%3o=dt2Z5@=7!VC9@e_|Uuz=+#cCf*FJj)=TN+(n
zeeTcvzkfIuo0}(oUA5f)ca2Yp2q?mG7KR*?y5i+7GA;M6|K7?)8&-52wVr+9(w#re
zYi~o{CF7O4#?aC<HfU2^iHPx)w|7oH%9Tw`E!k8y|N8F5`{E!b*(?Y-W;FlryU+VQ
zePcHiEPUaRmwfSBZJAq?ySw`-+wT!S=54I_^>V6we~l6(1mz4K<t>%{`qgfIc!@~4
ziEPEqTal}_nx4O`$!>M);>UjnpuV;^*s*)+zdz6a|M|1o|C-2pQP~r@*S3{ze|{$4
zw&cX5?Ok)vzm5&x^v^%ur;CpT6#v31@5FXjy*2-yo_e<ah2q7=JKGW-9-5rLSMv8M
z7tNENvH3FRfBd?x+o@G1`c#@-KTZe|VfGqRH^#l~d%J`yO(*m9zPh*DU+NfLy?wbD
zUc2l#)Uo^Pzb{8sRyNJNaeLSKa~`kXzTRxGL}G2!)>r((!jQE6fJ^zEkIZYki?=T;
zTXk7S-HO`$JZ0v;kG0j`q9lBJv`%YFd|eJIbQkb&8*H3ptNuDXe0^8nqrSzmviJYa
zJA8y+@6`F%uj{XWsyHM0sY1+VmOdoN7z4BppORNoJ7)L$Zm@QE7vB@J;@rEzlO~_r
zS3S+|@wcn1=k?Vt(glS<Pk`3p39I+c4LR7;x$WIkKK8lC-flHDeRnz>60HhsUa2=W
zJwGGAry#IIq<o8s`TvC1X3hF)p>H35uG;+k?Cd$S#AG=bHcYZr*H%@ne0OJOed+md
zQP;>lKRP??AAPI%_qPB4GL2LD_W#~K5s&ZrU6cH{LPK1A)AN+nvnOZGHMCYYf1bT^
zrDJ^Yw>Q;Yiz@7j{QdkAe+jEFsk}Rr`}5zkT3+5oi+3pJKV)ite9iv<%Iw%o&DRw?
zQ9&Pk*G%RT@DG|a`3?W`d-mV|9qpc9k#Nt3Tl(C$Z(sh@%h%UbzW4;P`0GT$C7*<5
z&Yk$JqVC_R<zcgaf3v)G@!_`$yFFhP{$8xe^Ti>?>Cw3uucAvg_t{zbUTC+Ochq~D
z%brEHo728d?DMlzbQQVU%*3GJ?R$-zdzw!C#-`h$7oUGEleMq=_h;wAg{LK^sAk{1
zbm-DoRk1#?ttRI4?d#v&Il%Dlj>0^J!sm@q2Ypg2TUYP3J;NO|X>!~8SmmI*eoH)#
z1%@4~>`s21y!`x^qI(%3({y#`%r%_-T&(l`<S9><e9hi}wtn~W^Lw0aOg%mQqCTcv
zOzyXhiwspYo21zP{L0D6d;ivUeqcF2&-nhg4RdclvytC<*4H^|+m;XR`u{ra_QrS@
zf3~)L&$73q;GV17h5r_x|C{kV^^gA(&9v@V$C0^{#b1}@tzRuHdsLR+_D8~uiRwWY
z?V_Wc9!~!G_;2r@;=cWRtgor&&-~S2|Gd`Rb&vduO-ozz_kA^c-ur9Mz5RQ?+ntj(
z&AWN&kb3t#k$LOcKUMBs=iGj;=Ji>Nd7s{CXlG|;Ki#&o!`Z3vjpgU)=-WSRsy|ll
z)xYxp!`H|88SRZLY=y#4*e5=#32NQ`>gCia?L`uf;gWuFSy`Vd_bytzV{zW|a{>QP
z&oiFycdc&A;%297>oiXN{QUe!eo0`R-2Yywl=Cys*Du~_7OmsmxpCU|4}$-sOJ%K&
z)Gro1d(NYH%GBC_FV#WrJ-8+|aLSf1U*49MHjC@U{h8jFer-+Pw#Q;eG*m5L9{(-P
zt{?Mcn#uB|%eQaY$``-;nTGaf`FAH*zU=BMvSXA8i41l9c51$@dbi)TdzbFaX^7n2
zbY$-AlPh0Nn)G$i;vLDcnJ<mA!`T1EpNsW7cd#XJck=ER0(sWv1_$aF|Ns2|-~2!3
zSrb+~KfQCOrPH?TmgL87|D@l(egAm>MT4~TC3_>bf1d1bmz$Zb8k8p<x9)7&lEuZ3
zj`fPaE<1P5Ls-_&>BPLrrQ6o~pOB4B`1NjI&C*SKn(9>&OUm~7efIn05Ip&XK%Vrc
zin1%$yZfAYRNnpBV{dTd(j6VEF6*XkrR7tmii(MHcB%)YR<h0w+P|?-{{Ol^OH+3J
zV$srzQ%>34Z~JY>gtu;>z_j=OTDi9*YwKT4>$&b_fj8sAzn@f}uT-0UcAoM6_50&<
zO1tc9!{^HcMVF}R+W!6dD(hn4i-}(RT3V-C&({dEc3Ov9zk2;r<jj(#%irJJ>it`P
zv+<?4J71LpKfd_#?Tbsa-pO05?W?DL7Awv*n`P<ZRWxaZcE!hATb;H^UljJ&dA2`L
zsnkgGq-WnIqsrhi-6ijRbfcpzDjq6LbT`a=`SM@s!R;a8mw%RpiKJG?&Ye(nB)~)T
zWXQDeBOk9!>6oyi*woT=Z{cG$P-`zTbm?A`E7xrNpH!{VI3-r~nAd4ls@(bI7UGxx
z6|7s~yL{>L%R0sX!x9z$_Xe$)964padCgm?x%#EvIqO&N{&0}h>aOvl<_R}%CuYb;
z@W#upy!UC&jf#?}=-V$u&Ro!(q-e3?xTH||J-_)cZEsyvwCb|{Gri6AXJyH=30JRO
z5y;uDvm~l5Ew$suqw1#Acbknbwb(QXM5`NHE5ChiU;6dye(&dP_nop#j~=a;R51OZ
zsh<_Ody&R(Y3Z%?w%2N#LM*e_oeg_e(9!1<s3Cgt$DVt<N7RHrw;zdZxFvi0rOl+%
zTW?-l|F_JmDClyX*7wWKa{jYVt6FtE__uTVcbPJ)^57^Zx9NX5?wxt^jAO@if!QfK
zr_O`D)vawjDSI<-+>RYjf6so|Q+rCI+V9#z=XO{3h2^iVXx`mFK`T8}BsJc-`2%~;
zw>dvc<}J^?v!n6c8S}siJGc$Z-YI|eShsZT*PpMlta@`a{jE6nTqt%}YdT}a#Z>#I
z)OY@3wkPWszyGr5aQ))0MN3rF_eN|tj$^;oeCzs!f^F;lE4WlwzOjs~{rmUIxoL|1
z>K}H#dvfK=W$pPwLjD>_*&#ubCPzizW?@?}b;Doz(g{1d3)lQ+S=l6M6@2QO)!ZrS
zb9v(BB|lYI<WGqT_E21WI*R4=omLx(pHFvw{$oDNR{eGFIX|m#p1h*mZSk>trB-$8
zwM?2cr)0s(&ZukaG`!q9)+c;_s=d|JbWStp;teZ29>jDPwKtzw5U2FL{)*!xy`JLl
zc^4HYJpNo2uVl=uHYH$sb=eBjR*_9-Ch)B^Dp%}xiJCS0r~QnmDf6#izwf`~R%nN^
z>|Fh8Z(VNo6jqnLT~v8UruK2fivOh#rZz9x<-BdnR<4(YDd%VIU%#;Ne_8XQKN|Cl
zRo)%qiI-ov?L~8es_N^P^+xxr-|IZr4a(-)S#y-@qT&UuV)0KNE%kHH7-xs6hgAA#
z+<yJ)-itRb@A6s}ujzTFGxy%Sc^{Tuy0Xjp-R;fOKZ|*ao>Zy$?=GwIPAM?@i{qNb
zva%)9CUG9F{mJ#8+iLEz37d^CY1mk*hCb7KGLhrC)lBi%WpXcHJlW}bimSUT;FFx-
zO3z*^LGh;xuE`pmNqXLML35HL*t{meH(`1$=U=bAyD_#z#O-7J*S2#E#uKACtWw`O
zy-TU8uBxz`U9~YUok?tK`}FM1U%!4Aw&dhgGL4fyabl6om0iwevK2FLFAleIHG1)1
zf}?YH!r|-g9%q{cmsXuF7W!K8X#XqTxyR3z<SBMc*~z_g^241S`kTH5T)K35;_miM
z>DTp?9&c@onl+oZ?(T$Fd^4xbi;Mnj)6Tn8MSbtrZ~7KFCpf;;^Ryg^-D5VryMD1y
zP+wVz%xgPEt1gW__68^ZXZbDBRGBL^b*leb5!t3i99+$}mG+&ub=dix+?7pBTT6~f
zF-gvscUo(mk{T-7uHR(4yG(HAsZG~ky8J)x;Bn{Z>^Za6dAw0~G%~yK(yDIGXE9Ba
z)-&@ayFO`Jr@_^_v_5Fk<R9&Vg>iF3Cv25&yc3&V<|cJ;>$EM4W`PY&fBxD>-R*Lu
zbM1-83-71;aj3jg3D|A&AtW+Ra0eG#?VswZfDA6rC00lMe?)!x)?WNGe~SNHo=s(s
zC+yCCdwcWrb8l-Eglj`QOWS?C{qJwi7GG@c@9FpIP0iekv)y0cOrO6LVrs~ioiQa@
zFLy|Os!*A$d#?ViG?%YpXUOs&H|4f<^Dfws!1=$oXvO54pZ=abacl9UY4hq9tmL#+
znjg7&)}h544EoAvRz`TO0*At4LvAZqqe*=)J~kei+XbuW9{ApqT6l70=09HcmhzH?
z-=^-V_$Zvj{NVnjdCqgsY+BmtBIR{r>4p_A=JUyk$hLaK|9!pQOtvDjMC9R*J#odp
z?JG;$b8>Sx|IwT1H}TBHK0Z(PFFza}`JMR9+`MF#|HiQBVCAoqxc;n8JyKR87&l$W
z<4v#2w>dihYK{Nxoc=as?HkKTP<4LU_sGW5rAwpt?T;)GIrJtwL%}Fc+Dm6{jb~~5
znXNZZ$?|dEpWrvKCuZ-$R)<G^+$*02`|v`$KS@R<KaHO2cFFRAESPfOcIR=|JMMF>
zO1tjPUaq44_3QV|)&E^KtY6sZ!K}gY<ymz8u}_be>|5~N)Fh(f>+j{w?45T?rcPPo
z{{Q%g2|F$u!Rnh20eiPbeXCSYer)&8cpA$ymP4<DnuIE>17r5IeHLrCky}<ezhvK@
zrPpr$-1Xt5hCs%N$DJP~^|!v8a4y!*`(FFGGc9}lmWyz&=x#kSch2SXs{XQ)j=rX~
z)1E#1@uT2V47<DPD$OMm_O-ip?3(N0>8GWm^=QvUzG>lX?vavbopt7J`SPW<`de2Y
z(-)neKPF@`hDU@v(a`Sx=$n?lL~!QJhJXERiiOKplpQa#I{#Sb`RA%~P;=ps)SYVw
zKMG$J3G%q_tnBi1*8Pe<hX15f!__C-s;^$UcIw61>I+JjE<L{{QrC)W#=%wn{43v0
z(9K<I_)T%?<$c0`<$0YR`CYuRqyGv^S$1fCrCy%hoIk5mT})e-Z1@wb;dJWGXED1&
zmEAtCQ}_}VoX+xPk8?Z7BYUl`W?M*j^w+SBt8eeT{N?;5aAEU!!VclmHNRbA#LmdP
zePMB})~Q4!?A5DR&-S<~`YP@ZjW|)in2l4jxIE|1iOTLbuTo@EQ~#W<TlDlZD7aqy
zyCC_4r=>|UNJ=Vh(}%ll>-%k@qmmv<A3OBru`HzUnF=0YcRkK<F!lV&UstcLUbJ|_
zr1P(1f1EgEG27tWe}k=%KF+*oA5XtoI|`ehi!CnNviR}t`<pizN4b2P^Rro8@6(+{
zi!{8s_MJ>hJMpGxi@)8^E1$Oa&OQJ7tySHhKR=7*>;Dw~ux!0qylK<36x#`Z9WpaD
z|Fg|~XlRwiW_jvV0OQhK@Ap;f{(trJr+=(V+v>Bm+l4yq^@N$189eg4{^9GyQ=hml
z21dMW{Uv|wetYqcUneFUKV01XXSNg9%I9W%|I5#Vno4_IFLNJvaVZF?Sburvk_WTv
ztKZk!-`Mpw;(KSuT!*&x{d4RtS3j8A%q@4e{>4G|?Ch);X9Tlu^-HOIl+ca-)<4@^
z*z&TE&Ao-jlCpp07q=dnYZ6{<{WSex;LEo!JFllF`c&7l9Nnp@^1td`M&UihKius}
zkrrw_u0JbX_U#dM{aCqo>QmA0cgx>%pS!#4eNfx_ewm7=3E%cqPJJpWGHF%J?A)6{
zyHe9QA5BeD)4nw+>U~XY=E{$!73Q9N@#235lTi6958tLv*E@fd8fUEQ6c%~Da?$DV
zH4k=L3Rk?Fa8ok#kM^PJ-@haF=+6E4VA`{1t^GPBTen9WeKWH(eVdhkex7;1)AN1K
z?R?SutZZGLPJe#Rxa#?Lb~ep9$*aztyUsf=(?xCZ;{S^+J?^aR?r)lTYt}4_c?Nbh
zwJo1-$ejn*hbyk~vOlt9nKyg#;oN8~w^F0i)5L--HrcH=&wtn?pK~|u=i^T&SH5Ik
zFH`g4AiJgb=9f#BE?*!2JGYThWyiE<Y0GNQ+=|gt;y-rz(&g`OZi#+OErD67`r+3{
z^CNX1k7S&9oLRin#r>ezVz0J<3bWQH^Ow&GhzL278}Rw$BK4m+C;Bhm{JL1Y{>Y<T
zP*PK_zPCr>`evT|AHPmKQuY33wKg*O(j4*f&ihw`BtBJqvzohlUfj&>1qb8r&0X?)
z@~^GypX$bZ$jS8dF5dic<D~Mcdx=t?pIkAS`~2k8(9nmsA49U%<q12y6N<8SEm{;)
zBJwOWWXkcsv8Ic?+6;D>f?aetw^QTa<mSjZu_A4^zgx|{|94*V;iHK~S-)7H=QZ~0
zUA}ZV@TFYa`PX+}m)L!I08Uj0cmDn|^WK8*MU#UszdIe?S33X4!E3pobm*q0^n1^}
z%js1!S?i=%zMHUiZEm8QVTZ`c1^<(EChR!fc*W>+;LX=1MzVg&kN!3~p1W$)Z~M(+
zKCkHd*wg9GhL3`uovRdEbL#KK2~Xc^*6gTVfB9!qvH5x3UAJzB+wPt8Tx@I0`+`kc
zr?oddKU;lpr}eFm;iXES?%%7vziN4SThzCf+nWQdyw^XumGiXk!P~-45l{pAmh5d;
zcSS>$cb77XcP`PM@v(Amr}5X8;;lUM3-7<NjC2V*+}Ghh)B3+?N@U0jy;J9ft?!((
z&kmn!cUfDj{QTCNEjk~)BlG>w*M7hIIxD~bBaeOUvhTa^7eCRB5tw21xkk)ux%HEM
zZEXi8_xerb`DK5MqjR^3+VW+qw+Cr1F<!AGrS^{a$sfFNKN>!ZS@!&U_RK5b!8(v%
zi=#Glxwhv0WV?5IUsmU-TcOL(f9YB^^XL8lzvWwUrZ2lSYu3}%VbL=V?9`7Byj=c2
zB(Q9?Jd5ip>y+&5+27V{p7eC@lMxi{5&LC-jIVRI&pmmGoXk8i+15bavu8QK{!F=E
zs3XF+c>f))BAtV~&cu2&%bq?Dnx|r_-v0gD7mj+a=UMsUMT%?Jta@a&e9n$g|MfN>
zxF+9w_3m`|wDnPcb22;6zrK6_#)%~1#0xL^W@c};Jay_%y>7Wh%lXW}3;!=FdE8Om
zym;Td6Nh(vsEK>OuWh=E`@ySEu9!T}X*m2s|9|I<jS02thjX1a$ah=KEWKZM?3TI7
zx#wT=78r)sy4UWVaLW1LaskKl)23~hXHd1~_mM;HVq7oN+?HFXct>Y{o1^0z_{Q?{
zcT<xNK6jXX&aV<<B(6r!^FE+tcCGe!NrZXplyxf8OK1K*wY*}w`(}&9+wyLw{j8R9
zdA><uRcN^H+0TE>y-vj~{~Yn1lTTVo`a9=ILC?~5n+sQ_Oq#Pqd$!=yo0o*X)Nf%C
zD*w61-oPW}Ta|{pwbhT9St}pL>mDv)IR9<K+`F?kAJ}rnR@JhzzV+mVr>C#&d${P2
zP2lF<m9b)Xrmz2y|88FP=9SG0IyD`&R9}>|>*#1zE#5rYX(G?o{{2@b?C^eh;555S
zyFg#@_6;-BlYISri|ag2ZDFhZ_(=W6UQ6XSr|#_h+WGzU+m{<_YN~QKZg@72MW1_Z
zJO9V^HZl8ZET8LMn#hq|wc<rdyUL~iALY&S#bjOoI6Tr@s(U_HP}a$VbDs>jkNy1F
zjjIc|B@_B&cN={_)TG*T&r;;{`K42ys02<H`(`zlMV}kgSotje(_Bqy(bAokg4e!$
zSbSMFXh+K{{o{;6<v(pUr)}+#3~jP7H#kt)-80MSlYGK9mfc3*pK6C0R6P&Sv7f&0
z<B#NP`xX|iZQr@BDB;dU^S;7+O0QRHrl=<DX3|t!0&3Gu4*2`j!r_tL%$t&#zU*;g
zvaS~YX1?jn%(-)XXH?ro3FH4$+jIgWLXIeDpPD!M=uW>Wu5*3v9dch&>)aeQYj)=u
zPhJzVcaP&=&TH74`ps%?%6Z1J7bWc?OSdm~_sF0BqwPqn(eH0>mhPYQw2@^-orqg_
zxcT|BhE<==r7H%B6&0_EH+fa~?(dt(D>0U4U6JK4E3OwR-Zp)4cKf|2dtCp$?QFR&
z>Yxi-3!wb_M60RQUB%WLL9x9`lBX35r=MK($40X&g{!-3i?_YXtm5bAKi-k)R)4Q~
z(o<xa$;`t^F*|ou^gewrIqzwy(aqvbEq6W_$L+nu^8Kmyoa$ZPg_7GZT<q&(k;x06
z_=@kO<S%=prX#UZnkPNy&RyT#cWA}5ZP$*hc^o2=`r{YJbDIO7)Za68FHBCaG_?AE
zdxm2F@lP)8|DBnqzMjD1yjJ#(bc4aHSx&*xi}<#$eo@l?g!8ZbO~*%iy|%l{F6vLZ
zcx!w5`WFH%59hE)+!F~3G2Ei6Q_phnzggSSpUSItrsvnspYYc0>0xjAqI-*$6npqA
z_<y36+3K$1Plx~R%O>nNofud*FQ)svcGsqLTfTrNEESKf3|?N5ckWYhb3MCgc4YLk
zb5P@K4*$J4VZvLt*7~$e^$lu#@<BF54;Pdj|90dhU+2GmAH~Ay4Kc1pQNHYPerK8_
z|6Mf_v#XpxccNS3(!CK8v$KllUABDkF(OVP>-^08x6)EqZeLbD{oVXI<HaMI#nT^6
z<YrHPypIKJ)*6smC9XzwnJ-^*MjI5rdg3{6_T~>Kt-IIh%!&MQ<iI@R`Jb2fyUsmx
zXJ@f)y}$Cmo!i4tl=)gzf3rOoEmCTJRQOfOmV5FNPwrPwG5%8jgrU>A)JW`PhHB11
zp67*X+_RnRBEKvN%~$PeO?~HYv+>5H?}mM@b9<g{R^a({z5Z{^i89|GZ;$VPy2mxJ
zJlJNTpWE}L%hb;CCtEuIcjue1WAd~~bFOTO|26MLXQaXBe+LxKce!x~UwyPSTenhv
z<C?0x13Ty2c3Vlh27Y2)`{VP+<MP}$*KykEzprcM|M$0f&h``cAGGqjv^$)Ba^=hB
z^LE-+TwxdfPvlp5w`8id%%*T@ZO#~j!<Ac3PFgmhW>;<awD1l0T2#RUOBUu$DItlf
zuZ)cTd@NPGZQ59WXk)@brgPCx@?U&Py{I_BxTdz{FzW>SFZEB@I;~^B&H4FTO3KAO
zvG<71jE6D0$)1)jd3v9jzAu)Qo!5V7&GsbEnb!Y{>cyV-9Ei%=DL1QlUE+lDUgPGP
zxco!wc8kngz1Q~KF6Tx6mHj>Lbb5LEW##4y%eGDx+K|vztZd``%&9=5&93^J?f0kJ
zAj94YJTIzuGyZwW*hr_|UwKJ(-S^qq*Ddl5tNp~D>wfx@C;#hYi%9xi#f$$Zs;j(n
zIqE*KCyYt#jE|r1b`$f@caq-tDq5at32VP?`DW&g<EJgpbEk(yn_4HEb#L$GsEl^W
zeEHF4+QI#S{VtDITC4oBFKRn7cTt7bq>Ek$nr4<)-Fvumr^IZhq7^GYRPKFM@cZZI
z=MnkZ$BfGVbzd@GwN_|r+NzQt>a)I|-#h=aSf!M-ys#`&=EsY&LVx9dIzRIB`y+ZX
zLpAE)8U6EfpMy=hCATeF)Keq&c>n7Eh9*a9u0{25s~5&ik&|679KiQmQ<bUm_;J^E
zhgg}Cc9;L||0e91yt(e}_Qz{H+_W!prKv4nR_W)|wQ<Aj!xz@nFPMAy(WcCoFE?Hh
zh`u3ppQFsSLnwWs-^&_Z)6fzQ9?vVm9wIk)J1_dbSRh_Zmf_3<aK|jPL?maewr=fj
z@qBf^`zyBBe>6LP=H<sfHO0TpR4qH5=iF-i7Od{SX`lPqvu6#z?=`Yk?*06?_)qDc
zx`cZ+?vXQJXe>Ige_2Ls=F9T^&mZgw%rg+kZn-5JbnJcYmwFM_PHSEESxe&cPIfF~
z)}Jpe;W5E4@i`k?Mc%uO$K}k+4Y%6Q$*wf8vRfZM+pX9m)b~BF_pC?mt%0Fa55!H_
zX*Rp(B}c@f?aSRuI4%`z-L4<^rzOV!*oFUr3R6xAJkrqa{(WxWsuryolG5Kl{^2ve
z%hBrWxqY2f%i%{l%fcIDe_rv*R_0v4bf@Iu$(@>U)=vK(^4AN<Hu)@h4Jufe6bqLt
z33jDy5n6Tl3}`(0`Li=yoqvWUE_^!i#f!EZmUk}A&@O%+Y`Wy=y59k(Y`+^+rEhTY
z^4j!5V1|UG<I7@^C$B)}B!SFv1evq^Fi$(5R+QSYbHS4)TiCqilu7#k{9fEOY155j
zI_;|zWy|iiKid5;K}KM!jac^l+Hcku6+PUhy_>Mt)|MSK$KKV_c4ThL5zR>#z2-DY
z^2vs5@!8`1^VsA5jU6u8CmwUox%%PZQvS&N>qnwCw6c0fxCn8*N)ej5;_1c)g<p3S
zYvbNe0}ZCDSgE{wboQJ_b>a1X7k5RsM<QoRF641ZK8|vAn`2dJ^g;fvJnzPP>pH=e
z@P-Z*5x(p|#)4&f6L<m_-k04}b-MV)e+?O-@{ix%-kd#co}Lv~qR^6rXIEAR+n9^z
z28-~m%({^3X!&Jl|F$!>p#0}H!RI&M-@Et!mY3!8ZR~z;Izu5UtK8#aAj|bjcY6Ny
zizpO|znN*e`e_zZ>P{9-P<bI7TFWti-qVF_*Dco=%ZJYV{rKYaYeyDsU*4V>e`U>@
zA30G%=8vj*)eH_^y?3tord@MQ-21*?RTl#r7AX{pXP3D}U2dH2>aG~qBy#4%nrWS@
zG*j~UJ{#`8H*a1*>Kz%mmF}g|!7+Q<VpSR~%4L`yFrQv_tSO=V#4FwNiCTPu9(P>5
zJ}619b<vpd&_FQwbVaZSAM3lsUB`Fm$0z<3P2F>5u7A0#?zz{+j2{|R^u>}N@9UK|
z@90ZvTgI%vTt&UJk4c2JbGL)Wq>ElHO*6l<vsLmflE~+Jd1J@KOck#sv!|_le0*l!
z-HMsk?eDCj*1S$>u&d#A2#~q9yxS|P>esy3-7fBoT}?+~MMO@rc(pW1-o3QYM>2<N
zrmcGS;pF)rR+koJtWMf+X71s`?7CM@GB^aZN8fg7Ul1M{D*FBY#UO`AdTzOAKWj|l
z6#33->}b8(U{dyGNy#*`jdp=sl>D|l3eem1Y2{S6xML3=Hj6!<x|88Y!d|7KJIcGa
zc;Bga_h#(e&Cvbn^P*YSGb|qMOKAISbkS{6k??C_SM8+xGd32=zn*68#wGN|@^j@q
zKmJOa7acr>FZt_#G`|o~nFcF84lZ4~T)0MLLdJw0pFvgE&7ZqoXuRn9-86IBv$VY1
zMn-3Hl4=)aNWPR7E~!+@zFGXNz5bxEzfPKLv)Fk(X9k7VDNmLtyZ3eUDa|>wNC{k`
z2uTT*-~0CFR;$v?508E)-m$iQUvT@{u1l9b)G}D~82;W9_x-81V7ytyL*`|P8eK`%
zH{|}Y-q+Gek!==xZn~49VP8>u^Jk_4wJlq=x@}!08^PUa9d6Q{vSRIJvHPsX`)$hS
zJ%9Fw|9RWb{es0eZ%Dq8IGng$C+?5SjQ`fw%Dw4<ny*qA9MS{p?(J)1yBH`@^yGwK
zNjs=8vp4BZ$;!@(dHdGpwRum+<EEJ>S7y$u-n}8gbH;yZyXjk74)z&N4!*obeM_r;
z@$(H_Q^j7T9MJzKXVBO4V3|pliE&FnQSP?qt5>_aPh2oz$7kma9%<m7y@>10z<B@M
zx!WxCW<0#`_d@>9F44q)`t5R;j!7?XiCl70EAiBw`8rjTzFylJpw3(;nfbA7;qNz_
z?|1S!+OZh7eAssVs$~2#ew~&hbA_wV)ik*pU5#FS_3K-;<;zyCy)1T|)!0V-G|y#`
zNrz3%S2YRnX`gP><bCw><Cn_4D<(5C>`%Y8Ms0?o%axlyt+>*DI6pe)>{S$`y_e5R
z_w3nQ?^>3h|Kj#$``O4nVrP1Ke^-37<hv?z>Bps2%UrK&w>hsr6R^~A&hg%gb%$FQ
zu`)b*5<9_A*Y+=X0N3@9<D+xT2P+@htuJ@4-TO{HyFADJAdkGw^fNqHMJ725PtB-4
zx?x`_PpH(9hjMP+&#huKq8Jq36=cr_HTphU?Q@e9Du4FI@-yc-;rlxZo1;_~o0`2_
zeectp2^CJA*PA5gT{Uu??X*lqy)a{uQHkZQsgBBeS4DO&NPV~TP4?fvHF5gSOLsKv
zD4g$K!lA%((>16!+v<bSF6U1zN9O9zay4?dw(^_LX(#w0;yY*7>d^Jty1n})4P>ry
zUFFK*lHBLJM77Ok-o}qFj3yPoS^k!7+RpRmJRbja=t-Z;<Dqz~pYsUssqQ6G)4?O*
zo+TojPfjml?kEN&mGT_^&rP~lukPPfH8tACt)y(<Jlp)Z2g*z<OG`=$tj)Q&r@e5i
zJiNVgOG{^8`{C>EHF5fvmmljEw||(GfBoO-$3K6*F%$1dpWBm^b2G~A->1AYQOq2j
z|CCl96BQE$Eo@+3zu?|n_MRQaE}K1;Rh=$=$X?O5zF#0_Qs((}v5OXOkT~Dg(CDiO
zwqmEAA)9!Pk?w{wwpU~r+yc~@3-fbod`dWk6fD+>ch~arCjNTc)H-2@vC9UJW!slO
z2aN&h7jNDES?7ttqD`x`&T*x+t?w_meR9{b2{m2LcjS3z{#aRFb#J4MknG#eDU;?L
zSvYgA{Qs%vSg!dm_K!LAsjt7AuhFVg%+qw;)~&qrtN14D*!)OCTe-q`@6iuI>7t@f
zeUuFq|3w}96k`{BTV&E<t%ZASZJ&9~UNrZ7R@1h2p7yAEUB2zAR!py#Z+?DGaBC*R
zsV7k?S9iqB*8MlHSGeWKT+Ug>ep;usd-Q)l+E=r5+p@Myn~Pohn<V+X`F>_{JAD$f
zJ5*J?Y`Wu9gWT}j?310>?!N|ZfLV%eU7pUs>9@-@sJDB6`ePQw!t|yGJg*h|-ObhY
z7nx1(j*9+nu^T-1lgpny+sVo-FJ<q}@As^;f2A*u+IF(#&?2S(>mCHWet-Sa9i5b>
zuleg@AMX!z4SaTPu6D|9hAE!AJXRIXoxA?{(^uLh3WeL{&Td<y<`u8De3`e`wapxA
zVufJ_hc{a;h!UFwD)AHge}59aY=3&;`>y)%4{OpN$Ez<E+FJ1{{_f{c#oMe3-uFN*
zy?!<Pg~Ovf!&$CITTM-$39bCj&i2!PIk)~fuCxj>_K?#~TaLc#IkJOc)y~MZfq|#*
z$k)Fqye54~C`f&AN3@M;``?*t3gRopJx%#euQX~sayQAOJLOi4-evoJi}%T~8o&9l
zW?JBBC%NSLYme<<c=hCp$?MPqSB$<tdSvReeNpL_#m-lpSQbU?{Leq-6hp>^8maRq
zCieO1EI-8|RIY8iInDH7f9lt3uOf`vPOg0UO80!EM8E2zl?iR7&x`E0YNmX=wRMfT
z$Zw_<%bstO3W*3Yu~zPVzWnRk_&sNHqpcQMISK8NVCr!CoM{uxK5N#aXW6qvRNhTn
z7`gk}r8_deoAi(G@;?&sCt+uW){KXdzxHHaR=dWZRU5bd<1^QVM~t>#U2tpG^T>Rs
z*LMyuoIjh{+xy$a*5q)L4ue;X?xd`k#K6FvhZU{5ELx7-1^4yCc0U8pU_^fk+iJaS
zaYCEmyrt)5c1cEjVo;p6b1mD)oHrM4Usm2Qf7c?7_uoFw_FC9_%!tA3j_#x^nQ6hP
zjGenp=S6Ow_54>iTkf452Ul&nwXyI%_gDKZPuA*)$g>(x4!(RPjp6vCnlq(Ft151(
zumATZbR**ti`NHC_=L3>I=WB02K83Iej9(};B^yCk2|^!n?0UoxF3IM945xK`_}D9
zf61P(J0fQ~vP4cCx-h}idwx_YvqR$nE6J<*_W#ySczdjTe^x`sqtb~Xk3oUOr}9p0
zL8MCX?&RH1^LH=Zb?ejjp1>NBGd!`|)NYFAop{{2_rTw8(UB$03UfYKNw#{opAC5Q
z;4x=Hl#KqQteDi$tDBa#PK;+ircl@~dRA%XE8X)OPl&dy@4s^GO2ofyhF#4~GdC8>
zZ(T0=EMmutmmj_gW?j}g^YYazF<GX5zS#>`tY#P3o|E}-)6!OrW31Un|0=CKCTmq9
zae8GGYiG4j(4@&6Vkf_R`y%t&?%<2Fw`0~R_P1Z0JzH4b|53|y$LORFhuFpTNuN(m
zz1g|fa+zvG`3;`b>R8#ozh61G^X>n6?RK-c-oNAf{p0^kZ=C=C%2N$(XD$AXC+1Cd
zHLw)`EhQ<)p8Z1O5sT3G85e4}j%`_x3LdMTbNBabVRlyIL#G$$Cgz^)-@2XADI&sJ
zWHG;ftwz>m&}3EMY_p`mx_RG>=4EeQtF4=xnaw-vRI;z6!3&3A;npt+>o03swcO_F
z?vhDOU9`A^-Q&*L=qdBvKWIjzR<gc!IavFXYi@Sq{5Pz|g#o(8Pd-LOFA!y4`d>Ch
z%%P*!mi=<wmq-0Bxwkqxj@sM``4=9(9^{SrRiBUae>b-}bxQ2%bH%Cc4lZJzYuB!<
zJh*fAIU^n2+_gXU9O3KS?P;>Si@(xl-M2D6>8h10JEQ&<%7~ol&`R6T_0;p#jUD|_
zv0+>M=31#*wOG59-Z-=M<_SMvZ%@CXoI4V4{YAw@L&HM1ZrS?n>;CQ#xso@QpEY$R
zSv~o<WoHc6#?**D8B3+F0@AD=cYGH`svKV10SdDvDYo--CDp4B@~l)j&mwkIqQq^D
z?}A|U#X>hqr@UG4+gz^x%p`5gpvr)yD(YJ=X*^rELL*$fNK*QHXnv(%iN*G(w{jx<
zOx-;0oCT%F=-|VNdp-AmXJ_Noo2XoR@XUv=f-Bi)M1GMGiI^#ComDPtbN$8DlUr}j
zi`*P_<=Wwda`(m%J44&}Sl`5nA+dG^YksrLZJJrj%NxYMk+c1XZB|Nm%9Zvco445&
zo#&V>roLe{z7k~nxT?BpP1Le*?*!&gH}-zN7YSM(Ue<eW8MA)y?v>k~pLsqr`DM`0
z^Y(vRZZB)>cl}v;`}HdqcR?F@g-`?KuL83RJnk(1R#R$vP-*6?wO4g6E&JeM+wghv
zu7tLzRp~N|nQ9w(Pb5G2TvchuXzY=&mFM8>SD@k29bf<U_A+hfo3_|^#dG~h7nQ!&
z`hLh#5L9`0apUtd%M0w+UcPikXH_c8O7?=fPxsF5){kFktRW;?wp~U<%)qEIP54**
zJZt?AEXrFO7TKonyRr3i%KXbrR{u*rD6~56HE`X$WZ!!2)vGe5oxj+A#Fnc>ZEnWT
zJ@;h4eq~}Vcy~{?;I*S?t+~JP!|sl|FE%|_HeXzxwrcx+{}K*IA3xu2+k^LNUgs)3
zy_=-}Y_F~D5;Z;No{lvO<u+za3pwa>xp8`D4DXYsBeq;m`Pf@M)vct>^B%;jEH<sF
zU9xG9Qv!qI$!G&-<A>b+FE#pl{1t2B)*smS@?mL7Sr_ku_50(0JbK=@$!Mea=kQtl
zTz9M@y3Z-CbnH&qa_m^G{+0g|qHP{7UAkO8BTGoOwPwN&=~VCv7RM5iDsa0?@cy6M
zSMT|45Qw}4?nEs;9en@a(c3=v_rLy8xa@tt<*9z(w)OoTwK41T>hwNro@uM@oijUk
z{&npQhxsG=PAIKpvpzlX*S=##tJD+<&0BIN`n>IXyJ+!_wd>}^yxhNs)p*L~eGA&!
zZs-+O{rh7HGVxKruT`A5&5O8*kS}iO%O~8iRkeJ1Vxsb&?W?!$-x&BNIcS5xMAx9j
zuXMIA-8C!IATTpCd+YNv;<Bwi6Lv^DK^j`u))~liLlyunT6|&hmV~qqhu9Z6cQl=U
zof^CL^si$FijM4#m}hrcyXI)ap+$=xW?#1m-?2<ZeecDantzh&zVs$1F*B?dh*SwR
z3{Y9@y7s`<&=<-UFBJ;=d(tNQ<oloB_)ZwK;p6O6p?SP4lQt%}tvmig=2gU#s9CF)
z?wt9r;uU|qK>YJr)8^f~e*gU2Yf)!!wet79E46ybv%^8>g-w_F#y?6cn`Xw$ep~6q
z&)DJoNN#5F^xzT>#|c$emd=_pYuySBaoN^+J*>t_;-@;r=37k*R`)Nu(WT1r&C9&+
z(1P7X*5&o(r@xzT-nUzA(pK%ROH~n@oGdt6PbjTiHa%Wts%y^r)ssJd+#%p`M_D0g
z-?HGyILFOXXZ-#o+9bKWht)VprG8a0GqcP#rNEyPbohNVcy_J+W@<9$?d#<5=UL}x
z+Sk05YSp%EyZxALqHEApjqa2!D@4zfl<m{obAO7+gdOe5dwx0uz&5zFY+1Z-UP7?Q
zORlsO&wp(;a(103E~HwXy0dh}<Um2mlJKXuazNF?pXGYlm%mSWvPArK8DHEEkA*MW
zn;w3va7>>VBJ64uwS+6}(xuDa-`>==;^I^&<Zn-F4{Z7yy+v*LGV{DU3RYaUFTq1=
zFJt@<KL|T$WcF@yQoF~O6)u5OUaf7JHx)dh9pZaGx!%RhTKQ~Xm|4wRsfme!tcTwg
zwtzyWJ7tSUs>o|E?~QY^Ts-bLFN#zVe*D%{e);(?mm<S&`tNF*8D9Tw)e8Zo$B_p=
zo!|Rtx=x43G<Vfipwh7}<oeWU-@fku{d4*JJrUcDZ=KKaD!R03X{-Ic`#(;q&)>FX
zYtV^xA$IG(t4>mO6wp=bUZQ0vaxx?EHAnf9#lojowtZg;+4ZGy3bwUoq4|@KI&qs^
zy4XK%Hol}+Q_y&B`?6Edzowm^t$vg*L?pG$?Uwrd8ZE0Xj(5A?$K^G5bbtE%>(~9K
zn{|sJn^|&pcywJ}vwivVM@PHo*M8f5zwXcNlluEOY8u}r{to~DYxR9C9TkgPi>kJ5
zX{nbtaF3ihA?y5}R_+)41~WkmK-TY{e<(aU*Y|8=_?pOib5+ZiIq~wXo!hh|^_SSx
zMwT$RTm|p%QPA1B_gQkzo$$R+cPh&^U9Y_8>FuvyZn0+9jg8C1+9&wBh`7Fd`|{z>
z7xOEMOI#<lt5_vJ-goK~SJULmEnMAQ8ubE7N;me3pHbZ8vFiNm-n|~j{NHkzS3F!4
znlG{V(4s}U_wVbRHaD%;n9A97uGwJiv}b8Mj~Vop&R2+-vS<B5$3?EUcJ12b+AhHN
z{MOWyD>Iu)Wut1O-bB3n`Z)i>%%xJ(J-*&$zWhSu!n7%CwwH<YM;+{mxqoGjV&V1K
zb0=Oad60TB@CBq`UbMJF>g;;$PO(hu<4aw4Wy;6>n($fd{Jh%!&tkog|NJ@VWD=gx
zA)T`OyHm&uok_PY-TCwHz=Egw-npEvo%>c=IzL*sJ^y?h7yqFWo&9^CHAl^k2!$@>
zJS6Z)yY18Z*o8If%E@zk=7aK^{8bBwJ=OXWF6k3P$`)5#$$L<oYqqoMU}5u-S~f@*
zH{wp*=Z9JO>NBdmzDTTV&MNfC_vimV`{cvd$}HiW0iIFnkKI=-F0T1dxz}XAmD83E
zok^<<<c=;5GYF0h-I|lR@P)<+$47PSH<f0BXTSx8gUmnHZL(>zE`2rSg+P;VX#M@t
zKRYJ8ZBx&m+jFh0t7y}ASEE}y3Yoi79x=>y4U!Z+nGvWx!?NUs!L;D3Afq5H%#-s3
z0(N(XpA0f^F6+7Zd1Ca5vh$PIOq;mqc#TW)<9*A+?NqJ0EH++$X;Z5vcdm=YJ$+(`
zUGQDC<;y(Ro^E>@!mL=hKlkP(r&+E>A1}JBIr~&;M(wE}gU41bg)>V6ZTm99mQ1KM
z5YqkrRD1QjI87_AmtVhq+4JCzt`*k?hKa60qJ6=4Av4|2HYhe<n>x+v)F~HtM-HKK
z*T5-Lo-A>0=j-lM;&}efV&@lsKi}z7)`-ix3IvIq`SR_1C!eE#LiDkXh4L%acXln}
zskHeRB3Ss#=Y8Dr;1Urb=}#5=VuO@G7R}Afm+4B`Qg-F~WU1`z%<Q8@tLi-Nh`I)T
zdvnY6$+Rf#bF(@EcXx(+27;%3R%WkQq>=ysQEp?jed(tq2iCGHSvTI;B0gvL#ND$W
zf3BKe`z=y(c0;4zw>dgWm+$@f-mGSEt!%-{&VL%x@*a1ly8f)38XCH2@rCZwYDrh}
z9)$*poC#PxO;T!?PQmMDaXWz>UmXgA)fczkxyv&D`tBtQ6y~wT2uXs1!}0HemAzX<
z#Y8X4r#@D`C|qv!*{|f)E6+2D+pj&jQu1}$a~F3(mcLDsK`U3Ce=RzD)}K#zDjTD(
zcW$<l)P3?U(D9m_{|lW-r*?X{b>E7(y{`?loO#h=0sV`@<&bXcqO^Y-%hvp6IT-r-
zrTCc%UZJh#DRbt`T6Ve6=HIK7EfaQ2x2&<9cOg<G^v$A|EZk{U*753gr;a%~slPMn
zPHD55XExotM1<$+yBmJ5)Z$$CB%~E(%{mwC&BZJEa!dT550}~(IVW)MtadqZ>oMnC
z*C0`*?q$K+Gd#Whj~A`#oV{bR?xd9~H2U9n`X)c#C;qBl!>UW6L;TF1%b)vR2;?ok
zFkzy{t~Z~np2l9iu|s^$?u*JsQ|`^1*V?b+a!t<sh0Y|c4IXaU@rS*a9J{5pdKIY6
zS|XyPn)fK~U4ekkq|D5`zUxYoy0f}h3+vBN3<7lr0wM%^4t<~Llz+*<dinV;&vauP
zUj3fkH0{~5{OMByez-KKf{fkf;g+3q$33?QG_oyRX?c~!_s(0$dWAlx{&Vb8n{}_Y
zTub}BIL5%(($qJxieYY8kH|N+gJQqm?9h*o{BgpmY5Sc;A=ASDB)s1Cqt0PgfQN0n
zc$~^&*W9A0sH$IyMo)eIs3tw~Th-*-eT9AM)`zc^x0;$RTFlW@bg<{fyO&y4e{);j
z_p+><d{IjJyKel}U7Pkel_)g*+;eYFEBB-I$@xu-H+yJJRFc%qntYk7yGy9d@~Vr^
zozt>>N}@SY?$%Z-Y6Bv(i+8TjZCrUlZ^pua7`u|l6!vo6jeDO=by+p}V&T^9&vj!Q
zJ{&&n?p<8`ZBJ!qz~vbMFLWk(eZFaZuxVyXte@#aq4G_xMq917b@w%GhwPuY7|7zd
zEg>!Ej{3HMh1-|6`&qvK@Ktc5vO|fS-G}G<YElm_{@H2v<=yA1=^{14PYpk|pHo`N
z^)UVY6|OW9SIeR&95>aUyio~z<hRWOG)`9XNpaqt>FY1NF>&9P@a*dRy;=pYOJ*6Y
zI#M=8-6%FfA-wu`?f1LhtD<GBx0;&X{QOMyR`Ep^P$S~e`Fkrx&pf%6bAIw1{o^4?
zs_$N3ubZ7V@eH`VCh%<OGPNLari@0WdkhRRdp%toLqu;jNpAeA=rYUT7iZ4Io0snR
z6o>R|-dK2_e_P(^=p7BW0_L>#m6hBnzrU9~&ay*UZaOG9{)2<#ZE0!ewmDf$s_$+V
zZ|Ydny6o|tz0oBcN`f)7eO)&vr2Y8Sao|?ccX#JSX0lTbG*w&We$_09-}mY6d&@`q
zwf46zPTXE_uzde>k2C6vIvdU@t?W`ce~(k_jLNN|Rh(0HfSct`0#l!gM(k|9bt|XN
zggecOCDx?BtRz6X5VR+ISFht-9|hA|(Bi+$Yx`YO*I!<_?9Gf8spB4@=e@qXnR_cE
zIjZWHy{wIf6<3{*YT@$FIzFqnFK6dH8gk`YTJS}k8J4B5rc8J{&-V8`Q01^>z0IqX
zLlXP!J~b7Wzq-EfTTW(YiSPY(n|Y@`b^U&~`#bCNyd`f6`_Cz@{L-DWrEPtG!0Z|O
z)@?B<oEGfcab#}JM4wpOPSIN$3K5pel_Ct3S4AEBJaP7aH)WwsEJCkRlxEGDWp}MM
z>F27epzTPxzPumrO|)BIz8<{1kz4L;`PS{1^}`!(T#Qr+ow&rqt^2{J=b)tp6W&dT
z-}PF%yt}V)CwTAuld$7+=ge`M*u%F~B+~TV=fK@d($1gs^7MSRCvX<?1kID4H;bPa
z+<Woi_;tfaa-e0!J9k=Y&yVt461{DahO?Z%yZiC>>2^!*99I@wwD0$l9}OHkyV{&S
zzmk$Wc&6*YbW?85i947X7-YZA`MItAt>sS3quJMs@(y3WeYyDKqoW78<#}TF&EdHJ
zkwGAR!VYGJ27^~S=Dtn*egE&>`tzqwRe`pto$hP5nRh>C_p@&m|GviC|Nrs0KUL;B
z3&RDcM|=znTYk(xbbhY&_x107uKIspT)$4~!%<~rWzfXq|M;sXB{)A_kYNzw6)I-{
z0ZtW{a7hq@;ih6CXwM+S1O}Lt!l(cP!@!3}&CY#!%U?)<BT1o2|L(3*?-Cv`Pk_-Y
z70ejGLp^$mcH0UIo4dL*GAw!M#K>^q+;mrVh3ywFUYvL_@az8I^rg4nnr-}O@TjcX
zYv1R&7cU0729{aRHNCy9tB>QsHkO|}MFNHXZZ(X0A`Sw2f&%$@jy!Q$8GBx9m#?m$
z7qcy<#A3~z{|9XTudlow{_fq|*TS-b2XZ+-Nj_0{G_U6eQ;bG~LX48axe3yR*YC-+
zH_c9)=jQJ2o-QZ2{r2W13mighE*9;!&Fhc;{^nlZ_M5riu3U*+w1_FoKu28proM=P
za!nJ%4~6MF<ln!#7a5-ZWa`YBGrhUEy1K7F*nP0&uwHn0`1W7-%Xa5(zbyF*B)O}8
zqSF1huiw9a_3GWLcU-}F+1qb-T^GqOuvqe=w?Xsm)O1hBgD->Ccjn&u(LT}0Q(q)O
zv~j+|17*8)A%zVwkMi!kc<~}}`s)p+w=P+bu>Er9@82tYeD1t?{oee?qq}~~|97oX
z+kNKIriR;ZZ-N}Oy?D26-uC5%^^do$y&cfcy~yQj;u4>A+^h^Ps(I@|HchrD{Qmm&
z`||Y>`)<Fy^Pr%kPu1>f&h4!2x9{ZjFVZ-2e7UsLcj=m>$L5BG#p$uJ;pNx;`OF@F
z<3C{1sVBm~FiC0dj`k|C;^IfoPJkSCIzGtKu&_AzYTDL{w)~#XBu_`ikG0l@g~gYj
zY5i}u+5hN~Y1!=9*%No)op<qKV615G?YEKJl77CNynMoL<{57PofsJuOfPj-zgly}
z;69`2?QL>pJIk(J{dsx4Z|H1xb~b}ElV?m@8?lb>>(7<^iA?9&zb?7;wnVOMr_^`z
zU+3p{cFsO=myv;?L1(9U!mS4df1V_4{=Yu!>h1#-4pV$XXK#(%eK${9Mq<UyZKh{p
zW3pbYnUxz||M_+HEtA-@cQ@96vW9?5)sed$j~<zN$FTn66#o17FI&1~Utiz1uiyQB
z?!5WGe*WC4R^Dq@Zg>^A{`T9KuisxU^VHVRIC1KXj)sQ8-w1_c8}8<vKXR7yYwe%^
z7KO!11;;wKMK5}37vETYAaDEGSyOi{S#aP`;M;ZU^4{{!zME%V`)SHS+c~qWUVk|m
zeCuM>)+ft8Z@tcw7yDN>|K6Mr`<>I$mPKt%eNxV|Ie+)AUG8q~zfIfSZ0ozauS@it
z{glzmF0*mDOMLzQTPr_5JL3Cvzu)5n_xt?%El>AP*~y<gqrCg$iDT!!9OSApVu`za
zX0QGB;yBUA?Ng4LPCm3Vk!ij+%fa=T|7Q#AycAWv^wFMTHMP85w(nLbUAgqHuO-T(
zJ5ObOdeYh!=XU<=@V^~De%;%*Pkp-X^?x1j{G;5CdGq#~=lRU&Gy9`<$;e2{JhZo`
zN8;z(HN4h;tXraNj^1&+xc1nh-^Kr#Kl91j$y}A=cy+9o^KIL^`h<BCnZ<voWlBn3
zTqm1+^1VdK{kHn&zvX9q4{}c4vVU=?yGq7^<Nf6?@7esZZs~Nf?LC~Ymt><h<92|K
z`>8wah60zBv)^(z{p<KBEAjTX@m=F-^&XKi#yex%^CNei6P)kOa&!GlgGBC~m!e9S
z3T-NOb93ABe^c`Fa~=8b%KubM|Ca8%M6BmTtk&X7U-|ihpBoq!Zhm5YKXO}*>yK$}
zS+ggy|ErtVc}Ti+R?ZJ!AD=rmZ;GBieJ)*7&zBf|;_bI5PoL+nx@99(rnvUv#f!e7
zvp;|OT-y5b;-zzeVIoh}&$9d85njIR+$G=Uyqr7o&%WkuSFgTzU;4l7;r%}8!B?Ms
zcyD86wQKXbyqljy*}SV}xUJSWb#9l{f2Z$mN;f0J#h)F0l_~SP^I+pscde*3{W`&J
zer%=evn(Vd-b-fl+jeI!Tk@Q3zIV%#_{*Q-GFjivIWzOT*rKZR+$~FPr5tsBv`+Yy
zPpE!hW30PVp#AOHtIVYDZ;4XO{ZqVeWmd8C4VJ)%Lfcxe+|y|kXZorc@jys-VO;*4
zvi$r43!mwhxdj$}^Q~U~->h45@M_}p?3-Or8<$7UxPS4-(Zb-XX?K4vw!6YtlNw*Y
ze_~P1vWr?>moDtEe`G0RH)%nVy<x=WKOU~#Uniz^y*zoK>U>1?i^v#bRa^5PF-j_b
zXHEO=rCsxU%~c%@L&L($2`aDV&i=oC%dXyTxlh-PKkit&eZBsp$%_v}aeQ5PW~q1H
z+iXz6`Ju7AD0u3@3~lq!mvW9-@>^neJ>mQHLhH<AuhWP3m7KhL`}+0U*O&8to#-wf
z`akfu`|pqw4;*)voLt-e?PTide);#8{<<~#=U+B5I%C_itK?+vAIrI_J^%Z5DNmX<
zQSi&k)n)fz@y-9Hv3mA3Ia6i+e>(kP;vfF<pSis6zjD7_)XtT!mbM)`pwxK4<C2k4
z*_%5nttW#Fbu0SM{JHGS9m#)pgoCt_Pfj%Yp7`az&SmA(TSD6Io;;9vKH|4xYT?<G
zjqE)gA19x9E9Ce;+sYtkWB9Fzbs;Wgecu|^>Fe@--L}x|<B7%nQa=Ur9w`=HpI7kR
z-a!9FcFA*>r^{9u%uLFUpZ_l8a_rY8x7B|q8e9csx(w#9|1G;>jJSS>P5FKEM0e@d
zXAjqxY|p!UsdlgAADvcCohu8sPk2}EbNU3wf9qHK-t#VN&Xkl)eCNQ_U$kO!yXzK5
z<}m*F8SDQXD1Ll0^)&CileglhMLo*9I<f0p_=AF!o2u`8{MquJ?@?`^chq$9ML7ed
zY5q#vy<1%3FJD==WxJ1Tl9ILi_bO%c75z59RvhG4tG}fFZrAUf3$|zMy16<r@A03K
z?Q0jdnK#X|O}z9pK#}#Y@6FcQZpTOKZi~A4efhd{=`DFf!?<;OH6(7@8(#X`r^Z+E
zAdl0gRp}l3-JY2Nk1KT+@k$jOv0eXLP&mD4MzMdwqjQfuB!7xp$V8TPT5q4+_|h`}
z<ihmAvngBHdpe#@KJj^t!QOO>df(vPm+p1_6S#cS(mc;6BVMNP(T;D4`(Ac2lr8bU
zQ`#)xxPJMq>VU`nHYK7Kj{PMMZYJ-U-0)6lP4$ygCU2s7guZud_iyaEQ_{NpuB)2V
zT9?xgGJ5;IIk3yQ3s1ilZTvpM$u=uNFgM|Vo86LI9zEOtUYvV!;WkyR!tEbCTz_j9
zSZsPDRK84|d4BP|RnF%h%{rOEFClnZed29ZrD?Xs;`i5QW`*C1z9^p*WbGcVl=|nW
z%rTb5svn<Rxp?tn>gn)|bbb->^_+8Nuh^FH^?&Gf8x@|rx9++<+mw=)CiO;Xy~e3|
zGbfgmmS_GyW&GwwX=!P;dV=H~&Xp@SZ_B;AjBU@71rBdTq($HAaoyinUQ!Y=cfZh8
z`M1_D>f9d(hh}Zd`}}|V?YErv=_ejMiF$jjd7t9^3{lt48|$q;+%d2)ulIChT>I0(
zII?ufqN8t5Y&!5I<-xXe9m_8|>t;@xCp|}Ba8jMGcllD)t;Hql1FKKAS8n{~AZ;JL
zLvb&|<r6P5F3dc%c=6)A{%CXlTY1|v!vnuw*6UrUXPIczz{}VE|HUe96P8@r2jW*5
z&z(7Q=Rv^_|5N+^{kuEs|7qhlH_k>ZIgn?(Z|AJs=$|!OZf@@7*RHz$4!(6`%l_oT
zk5Z54F1#Z9Xn)Jsuix8udP&7>Uz+gj=Y{L{_p3aJw{Tgl;k7aCP+dT+@%bk!_9<?W
z7sy&;6?E}YSxRI=mC*<5=W8vnctXTA@VDkq|4-}Iy$ev3E!+8LyMyCy15S6VLV43U
zIjxa8!L#qL?=3Rj{pgYDsq(Zvp+B4@-iB|wn-~1=_2EUk`5#J_z1d=Z&CSlqXqMrw
z{LSuPH%HET?K<OL!LjRqj5k@`ox43%c<myMnKNewx(dCWx#qO`iwz$<T)WRtOl^62
z@<96eh*D?~X%VlK@@Lkxk6zwc&sUgP$o!k~X~XHQw_o!7YQ9xBapRicb9^t4+~xSX
zF?_~s@3&doH>WLi`~9zM_u2Y?y)CwDgM-suXUo4{w>EG4@&9WN=;nB5y#MN|8&oj)
z<MiHd<ube<bu>iYDqfI_oO|U3e~E_7qEHdl(+4=$_Z~SibB?PKIQe36Rz)1R<c2tF
zOXu!I8nJg{8&@vg)}>}zDt5NW_fltd)+?R2>1mIiwS1F1m$&_GnU(TA+iZ6J9{y=}
zIuCx}6o1RnE+o*uEn#BxjcJd6#+>|-UhV04u>Q~Qk|X9h8F$|QPiX&X*86m&(rf7+
zhmu96g=*p=A}#uEJ}D)AYdC%U*>-;8>CRpjQ+=TStE!UYzGa#*nVj!rOa;H!oAB+9
zX{`KNc(%a$?3!4`c{^_Be!INfFYCYS?v!^gUaa_Nt=r)}bLPx{NA6AvRLYH<*Xg}S
zaPtYB**PsS7n=$#HZ4pzpTO_1=aSmHyzTD4|G2o8Zw=u+x$9Jhx|+YwojZbmOPqsR
zrp!DhoSSzy|7b>I*@=Y;+dNwq8tjr!IC3k)x95rAn#rB~ht4~1Qg8lXt32m`t;2^k
z6Fz3odXT4bC~teFap~P=&0O_4j~<z_EMK}x#rw|Nvf1C{R;*ra{phgl+jZB^>KGoX
zXx!0x+-H|#(pzShyu@gwV;R1e{VHe9*dh6NPsQ6QBB}{|lfRX}sd>Bg|BvsP#q~c*
zE-n;aYbGSTJhiE2u7vyZ6UQX>JXLRwsct)J8obU{z$E9|^bU)EvzC>C^6HkfClic+
zS7#MBY;C!n<1uZAcGsfW9D7z~75})N{eImdThps{E{^xLR%D#_d;7X{a#}^3to7Ti
zJ?YDqW*doKO<Ch`YmdFLaq#y0o04|x6uGHKz0ETTJlDchE^Fm}jb$0a;s?in3JI<U
z*Ah$0`occWN~-5uDf|BNzw)#+wX=0bT0e!#OIf-8$19(kd)@Bq<-4)2B{pvaau#IV
zkN;g2o5*&4LvpylBKty@S3G(D<%MV8TP7*fwQXY4G`)rchU#zMOS~0)*zdQ+_}r73
z-YqUJ+d6kUU?h^ys!DPDm#vJ=^n5F`_R5vWTWo9o1(xMbNLhV5^ponlu0>aJZm-(=
zI`__fiDz}^N=%O)Idb;c-`;=wrFQ<cdQ&91fAgDHuddxY_1e#OUgB{->6#;^C%2Sc
zxvCqz&*^V+QlpA$!qlzD{`RWPJLT(hN9XUkx!X26hOfUMH*tlSI5<JePS=eW%*}ar
zp)>6ILGxAl9TM^jkEr4etG;i)@5W!(JGv!g>J(5mv(L19@&EmY%^{^%MXX=H;<?xP
zDlYShgVcQe)zwSii3L2AE_?H)Y_?vMvi;Mt>a;Z_3EP(VMBADg78c*^dK&oj-K+kL
z@>$>Be7Y<<vBNa#pLzbB`!D3>9$#D6=(nXYebd3kmoMy)XMNZBLMBpp#yp;)w~}Jl
zeRh6pkbmy&vZoGIk50N}X|>D${>OEBTMzftcQ2Z@*wEwJky=m3#&32ye{@1~O<fbF
ziCtN?>g=uC>mNNbWs|>FQd;W1CuWslhP~G9ZF$@_fje4rJx!OGMQy*GoT8p{E9U9{
zY#nXc6|#S~zTcB`w5ZvcqxSFL%AY@PamUO!%D82JGN@(w{;2Ql)j#gLuYBRMJ2&m_
z#EI6c59>|escx{z_*3GN;uPP6Dx(uy(<5SxpWb4wo1-siROc&wu-M$Kda2O9;*u?#
zPZFnlN2@#U-1T=`^pQPRE>v6(e;4-OW@k?2jPSmmo*(g`ae;mR8!Hpz_9Q>|yW3s;
z`<K(+x06p#%Z{HjZDQf$V=hNB-q$D0`@dhl^2^15_w}G|!_-&ZmhH8#udThe&+ctE
zzpS0itEt<0<fnj|Gv8z4qolMNyr<s*wTQkQ)i*V1<2=ye+|HkUKj3a`JD)tCu=CSp
zT6g<H@>X%}7riT3S#<N$#EBCZtmm;&vMzhaQ#13UaGd+^a|_RLonCAzyFqW#mY$vf
z_nMRxmujWV^OG0MHr~s;xK_T*U27HpVy_buw`PgYw3FPj-($u1<;Caj8x??RlE^oV
z%1M7zKJ9ez_+sk&)~ot-m-f^fa~DsZHgVzIIrdJ)?~e(;WSw#7^qDhv-j@8z7rWZo
zx$sxS+cK-WdHrP{m!+N#U$OK|<jk3`4m)nYefjF$rMsPdedm_`dZMX(-glFc@n7y&
zyY9|QJsp1I?Y2jzM_;wPm@RC6SMK}Ab$NG<S6;aiId}bDu~)V?TlX$mpkP`$?f<v%
zy=P;C0v^QAs>uD~>r-E}p|Ygpio9odczJz&{l{64R9RX79bcbix_sToM{MoN-`G-K
zIZP~*Ni8WU3BLNwH+1%N5s@2j&Hk^ycK`nSZ#$Ut|7LH?z1nw&ee3O)Z(hIu{=cvG
z@86rB|J5}gPTYR`&+gaHj-1{1@87z2dUr1s-txR!bD=X#{N#}%XXlod_WqVOw~(1R
zb7q!7-uB~f3(L>O?C{%tENqX_M{vS2C^x#2bK5FAEbB;A0l3;xYqd2<THxQHS7$e!
zW9PnQz6rae&&IBN@kVAYFQ5B^NUuG+{+eAZ=c@|5>v4C7;ljPTey2}xm~L6H&!V8k
z^w0d?@-xa`PO@H=QTlzl;XeDt8<?B<|193CYgQMKcW1^0UT)Vv!i5v8wf5H5?wTm1
zTz|>Ps89aA(T+}ObG4GkDT4oPKD}5xtzV|aD#B-Ruj+%0^Sob=B$x}xz5Q)q8+6RR
zr|wVxn%3Pfj`echeKAW_y?KSLaMwgo%QN$*oPp9GOPL?)-(nMg2`L`EZn9N7HzB04
z-U;k}-Po(gVkf>5c`;$@vDm4ztX8L`35L$_RA0GrbKRwyfa`2_J-mF!9~^Ml!s}9Q
zJ$LT<y=f`JM~`Or?6KdyA$wcy)<4gTOiQmlIN)%kF#CUZx%FJf^rl(cmMlp4ach0=
zd%dqBzs{~-FR7m$>>l5fpS1n5rG<e))+X+`8NKtRb^Lf9`P4|fl!+7$3QnJES32q9
zNrmh45)02x$>#r2xEqvwbD1vR&3NbKn*KcF<+Afy#?gC%)yf~O(>TS}?!5c8^17v~
z(lU3?Jr}UtH7zae?6$Rsuh;#Z{H*yIUt-}$sZwD_Z{I7DuFL)Bnp8YYkox97i+`S7
zX;5uf)(7{V0OgCNZ?6O`pZxFH_3IM47sEH_uKxag|9{WV2MsPC?(V+6!cb!Wf){3j
z&os1WDJ!LPddXT{Touh(8gu3Mii3@eT-LqD#qw^T61_e_#}BE6a$ePG(fZ8d8*h(E
ztPc?>>zki<z^~6r()H)1wb9#Mjw_rwa>RH0aa${^Ro8NEzTLLwzZTQxQ!ie;I8i^<
zV3la>M*oS=1h%zqsdk7hJD0b)c;Cv<?=$|d@9EnV<KE)5C2xEBqh~Euc{ko}yArul
z#x3%Z#9Za<riqgmE-c(%A9Q(AQ`6<;eo{5X;Is>FGM!gddIzozU%r_$x3u)1QTgt>
zW)=nq?Ae5ctU#mnks13_ySuNq%+%*#5D5HregC`p*{kgqiA(o8UYdT2fx$uP!ne5>
z^j7dO2&_G<H{Cv)KPI-@sPncX6GKDHmF3@F)w}<$iHZK8c2vfQLBV_XCE>qUgSLVu
zA{f+b|Ni}F^>sy;*X~`rw)!5IT)Uiuq4U7oZyEC+oD5P~?6i`HfuUfL?~c29{dutq
z4Wz!AXWei4cf^Z9!Q1+d-rcV(oz@@)vHODqr})lZ-J?^zb7j`%J%^JS98MiMa(3N2
zz5nsO>mNC>faV__xbJ>&`pA*9d;a`sJNEaMkpyUbX43l_cXJ!HyW+YG7cO4CyL9d}
zt-B5kw;Y)m7{YHI>(ko0y1C4zuB7D3+iw}cWv+on#>Sd!K5{aAI(7Q|cl(34-<C{@
zYB<B8@{WPwKy<=8xrul4exE#;w&oHm!?Lemzw1ZuJM{nh!|eUjRv(CU1bOGf_S-LQ
zYF{n+xc&?;-*M0g=T>G1oh`zTy1TD?Oy8<40Sfa*zTGjkfB!DLb$W%WiL?ygk~a(j
zi#t1Kzl{IC>;L+>>-VZXZjl7psSp=m|Nq5{6=j!Z+)Z=e$H%as6?PW)3XnmAV6NfM
Z{}rAKxxY^lz7CpK@O1TaS?83{1ORk9?ePEr

literal 0
HcmV?d00001

