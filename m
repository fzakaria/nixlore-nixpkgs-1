From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] claude-usage-monitor: init at 1.0.19-unstable-2024-06-30
Date: Wed, 02 Jul 2025 15:15:02 +0000
Message-ID: <421816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421816
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Add claude-usage-monitor: Real-time Claude AI token usage monitor

## Description

This PR adds `claude-usage-monitor`, a real-time terminal monitoring tool for Claude AI token usage. The application provides live tracking of token consumption, burn rate analysis, and usage predictions by reading local usage data files created by Claude Desktop.

## Package Details

- **Package name**: `claude-usage-monitor`
- **Version**: `1.0.19-unstable-2024-06-30`
- **License**: MIT
- **Homepage**: https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor
- **Language**: Python
- **Category**: Applications > Monitoring

## Key Features

- Real-time token usage monitoring
- Burn rate calculation and predictions
- Support for different Claude plans (Pro, Max)
- Timezone-aware reset time tracking
- Terminal-based UI with progress bars
- No network access required (local-only operation)

## Security and Privacy Analysis

### ✅ Security Highlights
- **Local-only operation**: No network access required
- **Read-only access**: Only reads existing local files
- **Minimal dependencies**: Only `pytz` and `rich`
- **No authentication required**: No credentials or API keys needed

### ✅ Privacy-Preserving
- **Metadata only**: Accesses only usage statistics, not conversation content
- **No data transmission**: All processing happens locally
- **No tracking**: Doesn't collect or transmit user behavior data
- **Transparent operation**: Clear data access patterns

### Data Sources
The application reads usage metadata from local JSONL files that Claude Desktop automatically creates:
- `~/.claude/projects/*.jsonl`
- `~/.config/claude/projects/*.jsonl`

These files contain only usage statistics (timestamps, token counts, costs) and **do not contain conversation content**.

## Testing

- [x] Package builds successfully
- [x] Application starts without errors
- [x] Help command works (`claude-usage-monitor --help`)
- [x] Gracefully handles missing data directories
- [x] No network connections attempted
- [x] Dependencies are correctly specified

## Checklist

- [x] Package follows nixpkgs conventions
- [x] License is correctly specified (MIT)
- [x] Dependencies are minimal and justified
- [x] No security concerns identified
- [x] Privacy analysis completed
- [x] Package builds in sandbox
- [x] Meta attributes are complete
- [x] No tests require network access

## Why This Package Should Be Included

1. **Useful tool**: Helps Claude AI users monitor their token usage and costs
2. **Privacy-focused**: Local-only operation with no data transmission
3. **Secure**: Minimal dependencies and no network access
4. **Well-maintained**: Active development with clear documentation
5. **Cross-platform**: Works on all Unix-like systems

## Additional Notes

This package replaces an earlier approach that required external npm dependencies and network access. The current implementation is significantly more secure and privacy-friendly, making it suitable for inclusion in nixpkgs.

The application is particularly useful for:
- Developers using Claude AI for coding assistance
- Users who want to track their API usage and costs
- Organizations monitoring Claude AI consumption
- Anyone interested in understanding their AI usage patterns

## Related Issues/PRs

#418299

---

**Maintainer**: Looking for a maintainer (original contributor: @zvictor)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421816
base-commit: 5c98cf024a827d1c69f93aaf87929628036fe307
